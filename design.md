# yamu — design

yamu (English name *yamul*, "yet another made-up language") is a
constructed language whose whole vocabulary is built from about 135
**iconemes**: one-syllable units with broad meanings, such as WATER,
SEE, BEGIN, combined head-first into words. Its own word for itself is
*yamu*, THINK + AND: thoughts joined.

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

**Every iconeme is exactly one syllable, and every syllable is CV or
CVn.** Two facts make the split unique:

1. **No syllable starts with a vowel.** So every vowel belongs to the
   consonant just before it, and no two vowels are ever adjacent — there
   is no "is *ae* one sound or two" question.
2. **The only possible final consonant is *n*, and nothing starts with
   *n* plus a consonant.** So an *n* followed by a vowel starts a
   syllable, and any other *n* ends one.

Splitting is therefore a three-line rule rather than a lexer with a
longest-match table, and **adding an iconeme can never change how an
existing word splits.** This is how Mandarin morphemes and Japanese
kana behave, and both are languages where speakers coin compounds
freely.

The cost is a small space: 16 consonants × 5 vowels × (no *n*, *n*),
less *yi* and *wu*, is **156 forms**. That is enough for a vocabulary in
this style — Toki Pona has about 137 words — but not enough to waste,
which is why the forms are assigned by a program (§3).

### Stress marks the start of a word

**The first syllable of every word is stressed.** Words start with
their head, so the stress lands on the head iconeme and tells the
listener where each word begins. Without it, *pe si tin* (three words)
and *pesitin* (one compound) would sound the same. Finnish, Czech and
Hungarian all use fixed initial stress for this.

### Sound choices

- **No *h*.** Romance-language speakers drop it, which would make an *h*
  syllable sound vowel-initial and break rule 1.
- ***l* and *r* are both kept**, though many East Asian speakers merge
  them; the assignment program treats them as nearly identical, so it
  keeps *l*/*r* pairs out of the same semantic field.
- ***yi* and *wu* are excluded** because the glide disappears into the
  vowel.
- **Vowels are the universal five**; no length, no tone, no diphthongs.


---

## 2. Phrases are parsed by position

**Every modifier is compounded into the word it modifies**, so a phrase
is one word plus an optional *de* word (possession, description) or
*mi* clause. That lets a sentence be read by position alone:

- the subject ends at the particle *si*, which is never dropped;
- the predicate is the first word after *si* and any markers;
- each object is introduced by *ka*;
- two bare words in a row after that are a relation and its object.

Without these markers, a string like *sen yo tin* could be "the good
person sees" or "the person is good at seeing" — free-standing
modifiers and verbs made sentences ambiguous in a way stress cannot fix.
*si* and *ka* cost one short syllable each and remove that ambiguity
everywhere. Toki Pona's *li* and *e* do the same job.

**A word and a clause are attached by different particles** — *de* and
*mi* — so the listener knows which is coming from the particle itself.
With one particle for both, *sen de pe si lu tin, si senrungen* ("the
person I saw is a teacher") reveals that *de* took a clause only at the
second *si*, and everything before it has to be held in suspense. A
clause runs to the next comma, which speech gives as a pause.


### Names are marked, not respelled

A foreign name spelled in iconeme syllables would be heard as a compound:
*dama* is FOOT + HEART. So **a name follows the particle *bo* (NAMED)**,
which tells the listener not to split the next word. Because nothing
splits it, a name needs only yamu's sounds, not its syllable rules —
*bo adam*, *bo yamul* — and names keep close to their own languages
instead of being forced into CV shapes. *do* (NAME) could not do this
job: it is a verb, and *ka do …* would be ambiguous between "the name
…" and an object.


---

## 3. How forms are assigned

`concepts.txt` lists the concepts, each with a frequency tier and a
semantic group; `slate tools/yamul.sl gen` gives each a form and writes
[iconemes.md](iconemes.md).

- **Tier 1** (particles, pronouns, the commonest words) must take a CV
  form. Later tiers take whatever is left.
- **Forms are chosen to be as far apart as possible.** Each concept
  takes the free form whose nearest already-taken form is farthest away,
  measured by consonant features (place, manner, voicing), distance
  along the vowel line *i e a o u*, and the presence of *n*. **Forms in
  the same semantic group must be farther apart** than forms in
  different groups, so near-twins like BEGIN and BREAK, or HOT and HARD,
  do not end up sounding alike.
- **Assignment is greedy in file order**, so a concept added at the end
  of `concepts.txt` takes a free form and leaves every existing one
  alone. A line can pin a form by hand (*ya* for THINK and *mu* for AND,
  so that the language's name is *yamu*).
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
  Chinese compounds: *tepon* (BRIGHT + EYE) is the sun.
- **No inflection, no gender, no articles, no agreement**; tense and
  number are optional.
- **A pictographic script remains a goal:** one glyph per iconeme, a
  compound written as its glyphs side by side in one block, glyphs made
  of a few hand-writable strokes. With one syllable per iconeme the
  script is also a syllabary, like Chinese characters. No glyphs exist
  for the current iconemes yet.


---

## 5. Open issues

1. **The vocabulary is a first cut.** 137 of 156 forms are used. The
   concept list needs testing against more connected text before it
   grows; anything added should earn its place by turning up in several
   texts as a compound that does not work.
2. **A jussive** ("let there be") is carried by *!* for now.
