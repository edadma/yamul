# yamul — design

yamul is a constructed language whose whole vocabulary is built from
about 130 **iconemes**: one-syllable units with broad meanings, such as
WATER, SEE, BEGIN, combined head-first into words. In English the name
is a backronym for "yet another made-up language"; in yamul it is
*ya* + *mul*, THINK + AND, "thoughts joined", and is the language's word
for *language*.

This file says why the language is shaped the way it is. How to use it
is in [grammar.md](grammar.md).


---

## 1. The constraint everything follows from

A language built from a small set of iconemes lives or dies on one
property: **a listener must be able to split what they hear into words,
and each word into iconemes, without knowing the vocabulary in
advance.** Writing has spaces; speech does not. Every rule below exists
to make that split mechanical.

### One iconeme, one syllable

**Every iconeme is exactly one syllable, and every syllable is CV, CVn
or CVl.** Two facts make the split unique:

1. **No syllable starts with a vowel.** So every vowel belongs to the
   consonant just before it, and no two vowels are ever adjacent — there
   is no "is *ae* one sound or two" question.
2. **The only possible final consonants are *n* and *l*, and no
   syllable starts with two consonants.** So an *n* or *l* followed by a
   vowel starts a syllable, and any other one ends one.

Splitting is therefore a three-line rule rather than a lexer with a
longest-match table, and **adding an iconeme can never change how an
existing word splits.** This is how Mandarin morphemes and Japanese
kana behave, and both are languages where speakers coin compounds
freely.

The space is 20 consonants × 5 vowels × (nothing, *n*, *l*), less
*yi* and *wu* with each ending, which is **294 forms** — twice what a
vocabulary in this style needs (Toki Pona has about 137 words), so the
forms can be kept well apart (§3).

### Stress marks the start of a word

**The first syllable of every word is stressed.** Words start with
their head, so the stress lands on the head iconeme and tells the
listener where each word begins. Without it, *le hi don* (three words)
and *lehidon* (one compound) would sound the same. Finnish, Czech and
Hungarian all use fixed initial stress for this.

### Sound choices

- **The inventory is chosen for room, not for ease.** Twenty
  consonants — including *h*, *z*, *v* and *j*, and both *l* and *r* —
  give the vocabulary space to grow; how hard a sound is for a learner
  of one language or another is not weighed.
- **Sounds that differ by one feature are near neighbours** to the
  assignment program (*l*/*r*, *s*/*z*, *f*/*v*, *c*/*j*), so it keeps
  them out of the same semantic field.
- ***yi* and *wu* are excluded** because the glide disappears into the
  vowel.
- **Vowels are the universal five**; no length, no tone, no diphthongs.
- **Held consonants are fine** (*zullul*, "friend": zul-lul).


---

## 2. Phrases are parsed by position

**Every modifier is compounded into the word it modifies**, so a phrase
is one word plus an optional *po* word (possession, description) or
*je* clause. That lets a sentence be read by position alone:

- the subject ends at the particle *hi*, which is never dropped;
- the predicate is the first word after *hi* and any markers;
- each object is introduced by *za*;
- two bare words in a row after that are a relation and its object.

Without these markers, a string like *zul xun don* could be "the good
person sees" or "the person is good at seeing" — free-standing
modifiers and verbs made sentences ambiguous in a way stress cannot fix.
*hi* and *za* cost one short syllable each and remove that ambiguity
everywhere. Toki Pona's *li* and *e* do the same job.

**A word and a clause are attached by different particles** — *po* and
*je* — so the listener knows which is coming from the particle itself.
With one particle for both, *zul po le hi gi don, hi zulsingol* ("the
person I saw is a teacher") reveals that *po* took a clause only at the
second *hi*, and everything before it has to be held in suspense. A
clause runs to the next comma, which speech gives as a pause.


### Names are marked, not respelled

A foreign name spelled in iconeme syllables would be heard as a compound:
*palvin* is FOOT + HEART. So **a name follows the particle *wi* (NAMED)**,
which tells the listener not to split the next word. Because nothing
splits it, a name needs only yamul's sounds, not its syllable rules —
*wi adam*, *wi maria* — and names keep close to their own languages
instead of being forced into CV shapes. *xal* (NAME) could not do this
job: it is a verb, and *za xal …* would be ambiguous between "the name
…" and an object.


---

## 3. How forms are assigned

`concepts.txt` lists the concepts, each with a frequency tier and a
semantic group; `slate tools/yamul.sl gen` gives each a form and writes
[iconemes.md](iconemes.md).

- **Tier 1** (particles, pronouns, the commonest words) must take a CV
  form unless pinned. Later tiers take whatever is left.
- **Forms are chosen to be as far apart as possible.** Each concept
  takes the free form whose nearest already-taken form is farthest away,
  measured by consonant features (place, manner, voicing), distance
  along the vowel line *i e a o u*, and the final *n* or *l*. **Forms in
  the same semantic group must be farther apart** than forms in
  different groups, so near-twins like BEGIN and BREAK, or HOT and HARD,
  do not end up sounding alike.
- **Assignment is greedy in file order**, so a concept added at the end
  of `concepts.txt` takes a free form and leaves every existing one
  alone. A line can pin a form by hand (*ya* for THINK and *mul* for AND,
  so that the language's name is *yamul*).
- Ties are broken by a fixed hash rather than the alphabet, so forms do
  not cluster at the start of the alphabet.

**Sound symbolism plays no part.** Making WATER sound "soft" and FIRE
"sharp" pulls related meanings toward related sounds, which is the
opposite of what a learner needs: the words most likely to be confused
are the ones that should sound least alike.


---

## 4. What stays from the earlier idea

- **Iconemes with broad meanings, combined head-first.** A compound's
  meaning is settled by use, not by adding up its parts, as with
  Chinese compounds: *wolsa* (EYE + BRIGHT) is the sun.
- **An iconeme is a general, basic concept, and nothing else is.** A
  concept that can be said as a compound of iconemes is a compound: cold
  is HOT + NOT, die is LIVE + END, child is PERSON + NEW. Opposites are
  mostly built with NOT.
- **The iconemes are meant to be a closed set.** The list has been
  checked against the semantic primes of Wierzbicka and Goddard's
  Natural Semantic Metalanguage, the roughly 65 concepts that every
  language studied has a word for. VERY, HAPPEN and TOUCH were missing
  and were added. KIND is a compound (GROUP + SAME), and DIE, FAR and
  WORDS were already compounds. The list is larger than the primes on
  purpose: concrete roots such as WATER, HAND and the numbers to TEN are
  definable in theory but too basic to spell out in use.
- **An iconeme has a broad, abstract sense in compounds and a common,
  specific meaning as a word on its own.** BRIGHT is brightness in
  *wonsa* (TIME + BRIGHT, "day"), and the word *sa* alone is "light".
  The specific meanings are listed in [lexicon.md](lexicon.md).
  `concepts.txt` lists the concepts retired on this ground with their
  compounds.
- **No inflection, no gender, no articles, no agreement**; tense and
  number are optional.
- **A pictographic script remains a goal:** one glyph per iconeme, a
  compound written as its glyphs side by side in one block, glyphs made
  of a few hand-writable strokes. With one syllable per iconeme the
  script is also a syllabary, like Chinese characters. No glyphs exist
  for the current iconemes yet.


---

## 5. Open issues

1. **The set is essentially closed.** 133 of 294 forms are used. A new
   iconeme comes in only when a translation shows that no compound of the
   existing ones says the concept.
