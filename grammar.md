# yamu — grammar and usage

How to pronounce, write and build sentences in yamu. For why the
language is shaped this way, see [design.md](design.md); for the
dictionaries, [iconemes.md](iconemes.md) and [lexicon.md](lexicon.md).

Every yamu line in this file that starts with `> *` is checked by
`slate tools/yamul.sl check`.


---

## 1. Sounds

### Vowels (5)

| Letter | IPA | Like |
|---|---|---|
| a | /a/ | f**a**ther |
| e | /e/ | b**e**t |
| i | /i/ | mach**i**ne |
| o | /o/ | g**o**, without the glide |
| u | /u/ | b**oo**t |

### Consonants (16)

| Letter | IPA | Like | Letter | IPA | Like |
|---|---|---|---|---|---|
| p | /p/ | **p**in | f | /f/ | **f**an |
| b | /b/ | **b**in | s | /s/ | **s**un |
| t | /t/ | **t**en | x | /ʃ/ | **sh**oe |
| d | /d/ | **d**en | c | /tʃ/ | **ch**air |
| k | /k/ | **k**in | m | /m/ | **m**an |
| g | /g/ | **g**o | n | /n/ | **n**o |
| w | /w/ | **w**in | l | /l/ | **l**eaf |
| y | /j/ | **y**es | r | /ɾ/ | Spanish *pe**r**o*, one tap |

Letters not used: *h j q v z*.

### The syllable

**Every syllable is CV or CVn**: one consonant, one vowel, and
optionally a final *n*. Nothing else — no syllable starts with a vowel,
no two vowels are adjacent, and no consonant but *n* ever ends a
syllable. *yi* and *wu* do not occur.

**Every iconeme is exactly one syllable**, so splitting a word into
syllables splits it into iconemes. And that split is never in doubt: an
*n* belongs to the syllable before it when no vowel follows it, and
starts the next syllable when one does.

| Written | Split | Iconemes |
|---|---|---|
| *xinan* | xi-nan | WATER + DOWN — "rain" |
| *teganne* | te-gan-ne | BRIGHT + TIME + AFTER — "tomorrow" |
| *tegane* | te-ga-ne | BRIGHT + PLANT + AFTER — a different word |

`slate tools/yamul.sl split WORD` does this mechanically.

### Final *n*

A final *n* takes the place of the consonant after it: it is said *m*
before *p b m* and *ng* before *k g*, and written *n* always (*konpun*
is said "kompun"). Before *n* or *m* it is a held nasal: *gunna* is
"gun-na", not "guna".

### Stress

**The first syllable of every word is stressed.** Because a word starts
with its head, the stress falls on the head, and it tells the listener
where each word begins: *pe si tin* (three words, three stresses) is
heard differently from a compound *pesitin* (one stress).


---

## 2. Writing

- Latin letters, one per sound, no capitals, no diacritics.
- Words are separated by spaces; **a compound is written as one word**.
- Ordinary punctuation, used as in English. A comma is required where
  §4 says so.
- Numbers may be written in digits.


---

## 3. Words

### Iconemes and compounds

An **iconeme** is a one-syllable unit with a broad meaning: *xi* is
WATER, *son* FIRE, *tin* SEE. A **word** is one iconeme or a compound of
several.

**A compound is head-first**: the first iconeme says what the thing is,
and each one after it narrows the word so far.

| Word | Parts | Meaning |
|---|---|---|
| *xison* | WATER + FIRE | strong drink — water with fire in it |
| *sonxi* | FIRE + WATER | — fire with water in it |
| *xiren* | WATER + PATH | river |
| *senrungen* | PERSON + KNOW + GIVE | teacher |

**Every modifier is compounded into the word it modifies.** "Cold water"
is *xipin*, "a good person" *senyo*, "two people" *sengo*, "we" *pepi*
(SELF + MANY), "see clearly" *tinte*. There are no free-standing
adjectives or adverbs, which is what lets a sentence be parsed by
counting words (§4). Compounds past three iconemes read badly; use *de*
instead.

A compound's meaning is settled by use, not by arithmetic: *tepon*
(BRIGHT + EYE) is the sun, not every bright eye. The ones in use are in
[lexicon.md](lexicon.md); new ones are coined freely.

### Particles

A few iconemes standing alone are grammar rather than content:

| Particle | Iconeme | Job |
|---|---|---|
| *si* | PRED | ends the subject, begins the predicate |
| *ka* | OBJ | introduces a direct object |
| *de* | OF | attaches a word to the noun before it |
| *mi* | CLAUSE | attaches a clause to the word before it |
| *mu* | AND | and |
| *xo* | OR | or |
| *tu* | BUT | but |
| *wa* | NOT | not; alone, "no" |
| *ro* | YES | indeed; alone, "yes" |
| *ce* | ASK | at the end of a sentence, a yes/no question |
| *bo* | NAMED | the next word is a name (below) |

### Names

**A proper name follows *bo*, and *bo* plus the name stand wherever a
word can.** The name is not split into iconemes, so it does not have to
follow the syllable rules: it is any sequence of yamu's sounds, said
with stress on its first syllable like every word. Sounds yamu lacks are
replaced by the nearest ones it has (*h* is dropped, *v* becomes *b*,
*z* becomes *s*, *j* becomes *y*).

> *bo yamul si yamu.*

"Yamul is a language."

> *pe si tin ka bo adam.*

"I see Adam."

To describe a named thing, attach the name with *de*:

> *sen de bo maria si lu xon.*

"The person Maria came."


---

## 4. Sentences

### The shape

```
[opening ,]  SUBJECT  si  [markers]  PREDICATE  [ka OBJECT]...  [PREPOSITION OBJECT]...
```

- **The subject** is one word, optionally followed by a *de* word or a
  *mi* clause. It
  ends at *si*, which is always present — after a pronoun too.
- **The predicate** is one word: a verb, a quality or a noun. There is
  no "to be": *xi si pin* is "the water is cold" and *cu si sen* "they
  are a person".
- **Each direct object** is introduced by *ka*.
- **A prepositional phrase** is two bare words in a row after the
  predicate or an object: the first is the relation (*bin* INSIDE,
  *ge* TOWARD, *fi* AWAY, *fu* WITH, *xan* UP, …), the second its
  object.

Because modifiers are compounded, every word after *si* is a marker, the
predicate, *ka*, an object, a relation, *de* or *mi* — and its position
says which.

> *pe si tin ka la.*

"I see you."

> *xipin si yo.*

"Cold water is good."

> *senlan de pe si lu gen ka ninpan ge leran de cu.*

"My friend gave food to their son."

### Markers

Before the predicate, in this order, all optional:

| Marker | Iconeme | Meaning |
|---|---|---|
| *wa* | NOT | negation |
| *lu* | BEFORE | past |
| *wi* | NOW | present, emphatic |
| *ne* | AFTER | future |
| *ke* | CONTINUE | ongoing |
| *pun* | BEGIN | starting to |
| *yen* | END | finished |
| *won* | AGAIN | again |
| *yu* | POSSIBLE | can, may |
| *gi* | NECESSARY | must |

A marker is a marker only when another word of the predicate follows it;
*cu si lu* on its own is "it is past".

> *pe si wa lu tin ka la.*

"I didn't see you."

> *la si ne yu yunrun ka yamu.*

"You will be able to learn yamu."

### *de* attaches a word, *mi* a clause

**_de_ attaches one word** — possession or description — to the noun
before it:

> *gunca de pe si so.*

"My house is big."

**_mi_ attaches a whole clause**, so the listener knows a clause is
coming as soon as it is heard. **The clause runs to the next comma (a
pause, in speech) or the end of the sentence**, so a *mi* clause that is
not last is closed with a comma.

> *sen mi pe si lu tin, si senrungen.*

"The person I saw is a teacher."

After *ka*, a *mi* clause is what was seen, said or known:

> *pe si run ka mi la si lu tin ka xiren.*

"I know that you saw the river."

### Openings

A sentence may open with a prepositional phrase or a subordinate clause,
closed by a comma.

> *bin pungan, finra si lu fin ka li mu ka nu.*

"In the beginning, God made the sky and the earth."

> *fa xinan si rin, pe si wa ne bon ten gunca.*

"If it rains, I will not go outside the house."

The subordinators are *fa* (IF), *ye* (BECAUSE), and *gan mi* (the
time that) for "when": *gan mi cu si xon, …* "when they came, …".
"Before" and "after" are *lu mi* and *ne mi*.

### Questions

A yes/no question ends in *ce*; word order does not change.

> *la si tin ka pe ce?*

"Do you see me?"

A content question uses a question word (lexicon.md) in the place the
answer would go.

> *la si ca bin gunce?*

"Where do you live?"

### Commands

A command is a sentence with no subject: it starts at *si*.

> *si tin ka po!*

"Look at this!"

> *si wa bon!*

"Don't go!"

### Coordination

*mu*, *xo* and *tu* join words, objects or sentences. A joined object
keeps its *ka*.

> *pe si nin ka ninpan mu ka xi.*

"I eat food and water."


---

## 5. Numbers

*me go lin se wan* are 1–5, *mun* is 10. Six to nine are five-plus
compounds (*wanme* … *wanse*). A larger number is one compound: a digit
before *mun* multiplies, one after it adds — *gomunlin* is 23, *munmun*
is 100. A number modifying a noun is compounded into it (*sengo*, two
people); an ordinal is the same compound (*teganme*, "day one", the
first day).
