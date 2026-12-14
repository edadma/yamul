# yamul — grammar and usage

How to pronounce, write and build sentences in yamul. For why the
language is shaped this way, see [design.md](design.md); for the
dictionaries, [iconemes.md](iconemes.md) and [lexicon.md](lexicon.md).

Every example sentence in this file is checked by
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

### Consonants (20)

| Letter | IPA | Like | Letter | IPA | Like |
|---|---|---|---|---|---|
| p | /p/ | **p**in | s | /s/ | **s**un |
| b | /b/ | **b**in | z | /z/ | **z**oo |
| t | /t/ | **t**en | x | /ʃ/ | **sh**oe |
| d | /d/ | **d**en | c | /tʃ/ | **ch**air |
| k | /k/ | **k**in | j | /dʒ/ | **j**am |
| g | /g/ | **g**o | h | /h/ | **h**at |
| f | /f/ | **f**an | m | /m/ | **m**an |
| v | /v/ | **v**an | n | /n/ | **n**o |
| w | /w/ | **w**in | l | /l/ | **l**eaf |
| y | /j/ | **y**es | r | /ɾ/ | the tap in Spanish *pero* |

The letter *q* is not used.

### The syllable

**Every syllable is CV, CVn or CVl**: one consonant, one vowel, and
optionally a final *n* or *l*. Nothing else — no syllable starts with a
vowel, no two vowels are adjacent, and no consonant but *n* or *l* ever
ends a syllable. *yi* and *wu* do not occur.

**Every iconeme is exactly one syllable**, so splitting a word into
syllables splits it into iconemes. And that split is never in doubt: an
*n* or *l* belongs to the syllable before it when no vowel follows it,
and starts the next syllable when one does.

| Written | Split | Iconemes |
|---|---|---|
| *yamul* | ya-mul | THINK + AND — "language" |
| *yamulta* | ya-mul-ta | THINK + AND + ONE |
| *yalanta* | ya-mu-ta | THINK + HAND + ONE — a different word |
| *wonsara* | won-sa-ra | TIME + BRIGHT + AFTER — "tomorrow" |

`slate tools/yamul.sl split WORD` does this mechanically.

### Final *n* and *l*

A final *n* takes the place of the consonant after it: it is said *m*
before *p b m* and *ng* before *k g*, and written *n* always (*hanko*,
"temple", is said "hangko"). A final *n* before *n*, or *l* before *l*,
is held: *zullul* (friend) is "zul-lul", not "zulul".

### Stress

**The first syllable of every word is stressed.** Because a word starts
with its head, the stress falls on the head, and it tells the listener
where each word begins: *le hi don* (three words, three stresses) is
heard differently from a compound *lehidon* (one stress).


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

An **iconeme** is a one-syllable unit with a broad meaning: *tol* is
WATER, *din* FIRE, *don* SEE. A **word** is one iconeme or a compound of
several.

**A compound is head-first**: the first iconeme says what the thing is,
and each one after it narrows the word so far. The one exception is
*su* (VERY), which strengthens the iconeme just before it.

| Word | Parts | Meaning |
|---|---|---|
| *toldin* | WATER + FIRE | strong drink — water with fire in it |
| *dintol* | FIRE + WATER | — fire with water in it |
| *tolden* | WATER + PATH | river |
| *zulsingol* | PERSON + KNOW + GIVE | teacher |
| *hanjilyolsu* | PLACE + LIVE + BIG + VERY | a very big house |

**Every modifier is compounded into the word it modifies.** "Cold water"
is *tolcenyo*, "a good person" *zulxun*, "two people" *zulzi*, "we" *lebu*
(SELF + MANY), "see clearly" *donsa*. There are no free-standing
adjectives or adverbs, which is what lets a sentence be parsed by
counting words (§4). Compounds past three iconemes read badly; use *po*
instead.

A compound's meaning is settled by use, not by arithmetic: *wolsa*
(EYE + BRIGHT) is the sun, not every bright eye. The ones in use are in
[lexicon.md](lexicon.md); new ones are coined freely.

### Particles

A few iconemes standing alone are grammar rather than content:

| Particle | Iconeme | Job |
|---|---|---|
| *hi* | PRED | ends the subject, begins the predicate |
| *za* | OBJ | introduces a direct object |
| *po* | OF | attaches a word to the noun before it |
| *je* | CLAUSE | attaches a clause to the word before it |
| *mul* | AND | and |
| *cu* | OR | or |
| *wa* | BUT | but |
| *yo* | NOT | not; alone, "no" |
| *ke* | YES | indeed; alone, "yes" |
| *ru* | ASK | at the end of a sentence, a yes/no question |
| *wi* | NAMED | the next word is a name (below) |

### Names

**A proper name follows *wi*, and *wi* plus the name stand wherever a
word can.** The name is not split into iconemes, so it does not have to
follow the syllable rules: it is any sequence of yamul's sounds, said
with stress on its first syllable like every word. A *q* is written
*k*.

> *wi maria hi zul.*

"Maria is a person."

> *le hi don za wi adam.*

"I see Adam."

To describe a named thing, attach the name with *po*:

> *zul po wi maria hi gi lillo.*

"The person Maria came."


---

## 4. Sentences

### The shape

```
[opening ,]  SUBJECT  hi  [markers]  PREDICATE  [za OBJECT]...  [PREPOSITION OBJECT]...
```

- **The subject** is a noun phrase (below): one word, which may be
  followed by *po* words and a *je* clause. It ends at *hi*, which is
  always present — after a pronoun too.
- **The predicate** is one word: a verb, a quality or a noun. There is
  no "to be": *tol hi cenyo* is "the water is cold" and *vo hi zul* "they
  are a person".
- **Each direct object** is introduced by *za* and is a noun phrase.
- **A prepositional phrase** is two bare words in a row after the
  predicate or an object: the first is the relation (*yun* INSIDE,
  *min* TOWARD, *gu* AWAY, *fu* WITH, *bal* UP, …), the second its
  object, which is a noun phrase.

Because modifiers are compounded, every word after *hi* is a marker, the
predicate, *za*, an object, a relation, *po* or *je* — and its position
says which.

> *le hi don za tu.*

"I see you."

> *tolcenyo hi xun.*

"Cold water is good."

> *zullul po le hi gi gol za pilten min zulrunma po vo.*

"My friend gave food to their son."

### Markers

Before the predicate, in this order, all optional:

| Marker | Iconeme | Meaning |
|---|---|---|
| *kol* | ALLOW | let, may it be (a wish or decree) |
| *yo* | NOT | negation |
| *gi* | BEFORE | past |
| *so* | NOW | present, emphatic |
| *ra* | AFTER | future |
| *kan* | CONTINUE | ongoing |
| *xel* | BEGIN | starting to |
| *jul* | END | finished |
| *hul* | AGAIN | again |
| *ga* | POSSIBLE | can, may |
| *se* | NECESSARY | must |

A marker is a marker only when another word of the predicate follows it;
*vo hi gi* on its own is "it is past", and *le hi kol za tu* is "I allow
you".

> *le hi yo gi don za tu.*

"I didn't see you."

> *tu hi ra ga punsin za yamul.*

"You will be able to learn yamul."

### *po* attaches a word, *je* a clause

**_po_ attaches one word** — possession or description — to the noun
before it:

> *hanjil po le hi yol.*

"My house is big."

**_je_ attaches a whole clause**, so the listener knows a clause is
coming as soon as it is heard. **The clause runs to the next comma (a
pause, in speech) or the end of the sentence**, so a *je* clause that is
not last is closed with a comma.

> *zul je le hi gi don, hi zulsingol.*

"The person I saw is a teacher."

When the missing word is the clause's subject, the clause starts at
*hi*, as a command does:

> *zul je hi gi lillo, hi zulsingol.*

"The person who came is a teacher."

After *za*, a *je* clause is what was seen, said or known:

> *le hi sin za je tu hi gi don za tolden.*

"I know that you saw the river."

### The noun phrase

A subject, an object, and the object of a relation are all **noun
phrases**, built in this order:

```
HEAD  [po WORD]...  [je CLAUSE ,]
```

- **The head** is one word, with its modifiers compounded in.
- **Each *po* word attaches to the word just before it**, so a chain
  of *po* reads outward: *hanjil po zullul po le* is "the house of the
  friend of me", my friend's house.
- **A *je* clause comes last and describes the head**, however many
  *po* words came between. A comma closes it unless the sentence ends
  there.

> *hanjilyol po zullul po le je le hi gi sal, hi xun.*

"My friend's big house, which I built, is good."

A *je* clause cannot describe a *po* word inside the phrase. "The house
of the friend I saw" is said with the clause moved onto a head of its
own:

> *zullul je le hi gi don, hi von za hanjil.*

"The friend I saw has a house."

### Openings

A sentence may open with a prepositional phrase or a subordinate clause,
closed by a comma.

> *yun xelwon, salce hi gi sal za zelbal mul za jon.*

"In the beginning, God made the sky and the earth."

> *fa tolcol hi can, le hi yo ra lil yunyo hanjil.*

"If it rains, I will not go outside the house."

The subordinators are *fa* (IF), *me* (BECAUSE), and *won je* (the
time that) for "when": *won je vo hi lillo, …* "when they came, …".
"Before" and "after" are *gi je* and *ra je*.

### Questions

A yes/no question ends in *ru*; word order does not change.

> *tu hi don za le ru?*

"Do you see me?"

A content question uses a question word (lexicon.md) in the place the
answer would go.

> *tu hi jil yun hanru?*

"Where do you live?"

### Commands

A command is a sentence with no subject: it starts at *hi*.

> *hi don za lo!*

"Look at this!"

> *hi yo lil!*

"Don't go!"

### Let

*kol* (ALLOW) before the predicate makes a wish or a decree about the
subject: "let it be so". It comes first among the markers, so *kol yo*
is "let … not", while *yo kol* is "not let".

> *sa hi kol can!*

"Let there be light!"

> *vo hi kol yo lil.*

"Let them not go."

### Coordination

*mul*, *cu* and *wa* join words, objects or sentences. A joined object
keeps its *za*.

> *le hi ten za pilten mul za tol.*

"I eat food and water."


---

## 5. Numbers

*ta zi rol kin fon* are 1–5, *man* is 10. Six to nine are five-plus
compounds (*fonta* … *fonkin*). A larger number is one compound: a digit
before *man* multiplies, one after it adds — *zimanrol* is 23, *manman*
is 100. A number modifying a noun is compounded into it (*zulzi*, two
people); an ordinal is the same compound (*wonsata*, "day one", the
first day).
