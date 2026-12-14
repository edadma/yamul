#!/usr/bin/env slate

// yamul's tooling: assigns a form to every concept in concepts.txt, writes
// iconemes.md, splits words into iconemes, and checks the lexicon and texts.
//
//   slate tools/yamul.sl gen              assign forms, write iconemes.md
//   slate tools/yamul.sl split WORD...    split and gloss words
//   slate tools/yamul.sl check [FILE...]  verify lexicon.md and the texts
//                                         (grammar.md and genesis.md by default)
//   slate tools/yamul.sl respell OLD FILE...
//                                         rewrite the yamu words in FILEs from
//                                         the forms in OLD (an earlier
//                                         iconemes.md) to the current ones;
//                                         a retired concept is spelled as
//                                         its parts
//   slate tools/yamul.sl relex            respell every lexicon word from
//                                         the composition its row names
//
// Run from the repository root.

import { args, exit, stderr } from slate:process
import { readFileSync, writeFileSync } from slate:fs

// ---------------------------------------------------------------- phonology

val ONSETS = [
    "p", "b", "t", "d", "k", "g", "f", "v", "s", "z", "x", "c", "j", "h",
    "m", "n", "l", "r", "w", "y"
]
val VOWELS = ["a", "e", "i", "o", "u"]
val CODAS = ["", "n", "l"]
val VOWEL_SET = Set(VOWELS)
val ONSET_SET = Set(ONSETS)
val CODA_SET = Set(["n", "l"])
val BANNED = Set(["yi", "wu"])

// Place, manner and voicing of each onset; two onsets are as far apart as the
// number of these they differ in, and never closer than 1.
val FEATURES = {
    p: ["labial", "stop", 0], b: ["labial", "stop", 1],
    t: ["alveolar", "stop", 0], d: ["alveolar", "stop", 1],
    k: ["velar", "stop", 0], g: ["velar", "stop", 1],
    f: ["labial", "fricative", 0], v: ["labial", "fricative", 1],
    s: ["alveolar", "fricative", 0], z: ["alveolar", "fricative", 1],
    x: ["palatal", "fricative", 0], c: ["palatal", "affricate", 0],
    j: ["palatal", "affricate", 1], h: ["glottal", "fricative", 0],
    m: ["labial", "nasal", 1], n: ["alveolar", "nasal", 1],
    l: ["alveolar", "liquid", 1], r: ["alveolar", "liquid", 1],
    w: ["labial", "glide", 1], y: ["palatal", "glide", 1]
}

// Vowels lie on the line i e a o u; neighbours are distance 1, the rest 2.
val VOWEL_LINE = { i: 0, e: 1, a: 2, o: 3, u: 4 }

allForms()
    val out = []

    for c in ONSETS
        for v in VOWELS
            val cv = c + v

            if !BANNED.has(cv)
                for coda in CODAS do out.push(cv + coda)

    out

onsetDistance(a, b)
    if a == b then return 0

    val fa = FEATURES[a]
    val fb = FEATURES[b]
    val differ = filter([0, 1, 2], i -> fa[i] != fb[i]).length

    if differ == 0 then 1 else differ

vowelDistance(a, b) = min(abs(VOWEL_LINE[a] - VOWEL_LINE[b]), 2)

codaOf(form) = if form.length == 3 then form.at(2) else ""

distance(f, g) =
    onsetDistance(f.at(0), g.at(0)) + vowelDistance(f.at(1), g.at(1)) +
    (if codaOf(f) == codaOf(g) then 0 else 1)

// Splits a written word into its iconemes. Every iconeme starts with a
// consonant, so an n or l belongs to the syllable before it exactly when no
// vowel follows; nothing else is ever in doubt.
split(word)
    val parts = []
    var i = 0

    while i < word.length
        val c = word.at(i)

        if !ONSET_SET.has(c)
            return { ok: false, error: s"`${word}`: expected a consonant at position ${i + 1}, found `${c}`" }

        if i + 1 >= word.length || !VOWEL_SET.has(word.at(i + 1))
            return { ok: false, error: s"`${word}`: `${c}` at position ${i + 1} is not followed by a vowel" }

        var form = c + word.at(i + 1)

        i += 2

        if i < word.length && CODA_SET.has(word.at(i)) && (i + 1 >= word.length || !VOWEL_SET.has(word.at(i + 1)))
            form += word.at(i)
            i += 1

        if BANNED.has(form[..<2])
            return { ok: false, error: s"`${word}`: `${form}` is not a legal syllable" }

        parts.push(form)

    { ok: true, value: parts }

// ---------------------------------------------------------------- concepts

loadConcepts()
    val text = readFileSync("concepts.txt")

    if !text.ok
        stderr(text.error, "\n")
        exit(1)

    val out = []

    for line in text.value.split("\n")
        val t = line.trim()

        if t == "" || t.startsWith("//") || t.startsWith("~") then continue

        val words = filter(t.split(" "), _ != "")
        var pin = null
        var rest = words.slice(3)

        if rest.length > 0 && rest[0].startsWith("=")
            pin = rest[0][1..]
            rest = rest.slice(1)

        val tier = integer(words[1])

        if tier == null
            stderr(s"${words[0]}: tier `${words[1]}` is not an integer\n")
            exit(1)

        out.push({ name: words[0], tier, group: words[2], pin, gloss: rest.join(" ") })

    out

// The retired concepts in concepts.txt (`~NAME PART PART...`): each maps to
// the iconemes it is now a compound of.
loadRetired()
    val retired = Map()
    val text = readFileSync("concepts.txt")

    if !text.ok then return retired

    for line in text.value.split("\n")
        val t = line.trim()

        if !t.startsWith("~") then continue

        val words = filter(t[1..].split(" "), _ != "")

        retired.set(words[0], words.slice(1))

    retired

// A deterministic scramble, so that ties are not broken alphabetically and
// the same file always gives the same forms.
scramble(s)
    var h = 2166136261

    for b in toBytes(s)
        h = ((h ^ b) * 16777619) % 4294967296

    h

assign(concepts)
    val forms = allForms()
    val formSet = Set(forms)
    val taken = Map()
    val chosen = []

    for c in concepts
        if c.pin != null
            if !formSet.has(c.pin)
                stderr(s"${c.name}: pinned form `${c.pin}` is not a legal iconeme\n")
                exit(1)

            if taken.has(c.pin)
                stderr(s"${c.name}: pinned form `${c.pin}` is already ${taken.get(c.pin).name}\n")
                exit(1)

            taken.set(c.pin, c)

    for c in concepts
        if c.pin != null
            chosen.push(c with { form: c.pin })
            continue

        var best = null
        var bestScore = -1
        var bestTie = 0

        for f in forms
            if taken.has(f) then continue
            if c.tier == 1 && f.length == 3 then continue

            var score = 1000

            for [g, other] in taken
                val d = distance(f, g) + (if other.group == c.group then 0 else 2)

                if d < score then score = d

            val tie = scramble(c.name + f)

            if score > bestScore || (score == bestScore && tie < bestTie)
                best = f
                bestScore = score
                bestTie = tie

        if best == null
            stderr(s"${c.name}: no form left for tier ${c.tier}\n")
            exit(1)

        val placed = c with { form: best }

        taken.set(best, placed)
        chosen.push(placed)

    chosen

// ---------------------------------------------------------------- reports

closePairs(chosen)
    val pairs = []

    for [i, a] in chosen.entries()
        for b in chosen.slice(i + 1)
            if a.group == b.group && distance(a.form, b.form) <= 1
                pairs.push(s"${a.form}/${b.form} (${a.name}/${b.name})")

    pairs

writeIconemes(chosen)
    val total = allForms().length
    val shape = coda -> filter(chosen, c -> codaOf(c.form) == coda).length
    val close = closePairs(chosen)
    val lines = [
        "# Iconemes",
        "",
        "Generated by `slate tools/yamul.sl gen` from `concepts.txt` — edit that file, not this one.",
        "",
        s"${chosen.length} iconemes, using ${chosen.length} of the ${total} legal forms (${shape("")} CV, ${shape("n")} CVn, ${shape("l")} CVl).",
        s"Pairs in one semantic group that differ by a single near feature: ${close.length}" +
            (if close.length == 0 then "." else " — " + close.join(", ") + "."),
        "",
        "## By concept",
        "",
        "| Concept | Form | Tier | Group | Covers |",
        "|---|---|:-:|---|---|"
    ]

    for c in chosen
        lines.push(s"| ${c.name} | **${c.form}** | ${c.tier} | ${c.group} | ${c.gloss} |")

    lines.push("")
    lines.push("## By form")
    lines.push("")
    lines.push("| Form | Concept |")
    lines.push("|---|---|")

    for c in sorted(chosen, _.form < _.form)
        lines.push(s"| **${c.form}** | ${c.name} |")

    writeFileSync("iconemes.md", lines.join("\n") + "\n")
    print(s"wrote iconemes.md: ${chosen.length} iconemes, ${close.length} close pairs in one group")

// Reads the forms back out of iconemes.md, so that split and check use the
// table that was published rather than recomputing it.
loadTable(file = "iconemes.md")
    val text = readFileSync(file)

    if !text.ok
        stderr(s"${file} is missing; run \`slate tools/yamul.sl gen\` first\n")
        exit(1)

    val table = Map()
    var inConcepts = false

    for line in text.value.split("\n")
        if line.startsWith("## ") then inConcepts = line == "## By concept"

        if inConcepts && line.startsWith("| ") && line.contains("**")
            val cells = map(line.split("|"), _.trim())

            table.set(cells[2].replaceAll("*", ""), cells[1])

    table

gloss(table, word)
    val parts = split(word)

    if !parts.ok then return parts

    val names = []

    for p in parts.value
        if !table.has(p)
            return { ok: false, error: s"`${word}`: `${p}` is a legal syllable but no iconeme" }

        names.push(table.get(p))

    { ok: true, value: { parts: parts.value, names } }

// Every word between asterisks in a lexicon row must split, and its split
// must be the composition the row claims.
checkLexicon(table)
    val text = readFileSync("lexicon.md")
    var errors = 0
    var rows = 0

    if !text.ok then return 0

    for line in text.value.split("\n")
        if !line.startsWith("| *") then continue

        val cells = map(line.split("|"), _.trim())
        val word = cells[1].replaceAll("*", "")
        val claimed = map(cells[2].split("+"), _.trim())
        val g = gloss(table, word)

        rows += 1

        if !g.ok
            print("lexicon.md:", g.error)
            errors += 1
        else if g.value.names != claimed
            print(s"lexicon.md: \`${word}\` splits as ${g.value.names.join(" + ")}, but the row says ${claimed.join(" + ")}")
            errors += 1

    print(s"lexicon.md: ${rows} entries checked")
    errors

val LETTERS = Set(chars("abcdefghijklmnopqrstuvwxyz"))

// The form of the NAMED particle: the word after it is a proper name, which
// is spelled in yamu's letters but never split into iconemes.
nameMarker(table)
    for [form, name] in table
        if name == "NAMED" then return form

    null

// A name may be any sequence of yamu's letters, in any syllable shape.
checkName(name)
    val foreign = filter(chars(name), c -> !VOWEL_SET.has(c) && !ONSET_SET.has(c))

    if foreign.length == 0
        { ok: true }
    else
        { ok: false, error: s"name \`${name}\`: ${foreign.join(", ")} is not a yamu letter" }

// Every line of a text that starts with `> *` is yamul; each of its words must
// split into iconemes, except a name, which is the word after the NAMED
// particle and need only be spelled in yamu's letters.
checkText(table, file)
    val text = readFileSync(file)
    val marker = nameMarker(table)
    var errors = 0
    var words = 0
    var names = 0

    if !text.ok then return 0

    for line in text.value.split("\n")
        if !line.startsWith("> *") then continue

        val body = line[2..].replaceAll("*", "")
        var nameNext = false

        for raw in body.split(" ")
            val w = filter(chars(raw.lower()), c -> LETTERS.has(c)).join("")

            if w == "" then continue

            val g = if nameNext then checkName(w) else gloss(table, w)

            if nameNext then names += 1 else words += 1

            if !g.ok
                print(s"${file}:", g.error)
                errors += 1

            nameNext = w == marker

        if nameNext
            print(s"${file}: \`${marker}\` ends a line, with no name after it")
            errors += 1

    print(s"${file}: ${words} words and ${names} names checked")
    errors

// Rewrites every yamu word in italics from the forms of an older iconeme
// table to the current ones, concept by concept. The word after the NAMED
// particle is a name and is left alone. Prints each change for review.
respell(oldTable, file)
    val text = readFileSync(file)

    if !text.ok
        print(s"${file}: ${text.error}")
        return 0

    val current = formsByConcept()
    val retired = loadRetired()

    // A retired concept is spelled as the iconemes it is a compound of.
    spell(n) =
        if current.has(n) then current.get(n)
        else if retired.has(n) then map(retired.get(n), spell).join("")
        else s"<${n}?>"

    val pieces = text.value.replaceAll("**", "\u{1}").split("*")
    val changes = Set()
    var nameNext = false

    for [i, piece] in pieces.entries()
        if i % 2 == 0 then continue

        nameNext = false

        var out = ""
        var word = ""

        flush()
            if word == "" then return

            val g = gloss(oldTable, word)

            if nameNext || !g.ok
                out += word
                nameNext = false
            else
                val respelled = map(g.value.names, spell).join("")

                if respelled != word then changes.add(s"${word} → ${respelled}")

                out += respelled
                nameNext = g.value.names == ["NAMED"]

            word = ""

        for c in piece
            if LETTERS.has(c)
                word += c
            else
                flush()
                out += c

        flush()
        pieces[i] = out

    writeFileSync(file, pieces.join("*").replaceAll("\u{1}", "**"))
    print(s"${file}: ${changes.size} words respelled")

    for c in changes do print("   ", c)

    changes.size

formsByConcept()
    val out = Map()

    for [form, name] in loadTable()
        out.set(name, form)

    out

// Rebuilds the word in every lexicon row from the composition the row
// names, so a row can be written as concepts alone and spelled by the tool.
relex()
    val text = readFileSync("lexicon.md")

    if !text.ok
        print("lexicon.md:", text.error)
        exit(1)

    val current = formsByConcept()
    val lines = text.value.split("\n")
    var changed = 0
    var unknown = 0

    for [i, line] in lines.entries()
        if !line.startsWith("| *") then continue

        val cells = line.split("|")
        val parts = map(cells[2].split("+"), _.trim())
        val missing = filter(parts, p -> !current.has(p))

        if missing.length > 0
            print(s"lexicon.md: ${cells[1].trim()} names ${missing.join(", ")}, which is no iconeme")
            unknown += 1
            continue

        val word = s" *${map(parts, p -> current.get(p)).join("")}* "

        if word != cells[1]
            cells[1] = word
            lines[i] = cells.join("|")
            changed += 1

    writeFileSync("lexicon.md", lines.join("\n"))
    print(s"lexicon.md: ${changed} words respelled")

    if unknown > 0 then exit(1)

// ---------------------------------------------------------------- commands

if args.length == 0
    print("usage: slate tools/yamul.sl gen | split WORD... | check [FILE...] | respell OLD-ICONEMES FILE... | relex")
    exit(2)

args[0] match
    "gen" -> writeIconemes(assign(loadConcepts()))
    "split" ->
        val table = loadTable()

        for w in args.slice(1)
            val g = gloss(table, w)

            if g.ok
                print(s"${w} = ${g.value.parts.join("-")} = ${g.value.names.join(" + ")}")
            else
                print(g.error)
    "check" ->
        val table = loadTable()
        var errors = checkLexicon(table)

        val files = if args.length > 1 then args.slice(1) else ["grammar.md", "genesis.md"]

        for f in files
            errors += checkText(table, f)

        if errors > 0
            print(s"${errors} problems")
            exit(1)

        print("all clear")
    "relex" -> relex()
    "respell" ->
        val old = loadTable(args[1])

        for f in args.slice(2) do respell(old, f)
    other ->
        print(s"unknown command \`${other}\`")
        exit(2)
