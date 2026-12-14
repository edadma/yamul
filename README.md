# yamul

A constructed language. In English the name is a backronym for **y**et
**a**nother **m**ade-**u**p **l**anguage; the language calls itself
*yamul* — *ya* + *mul*, THINK + AND, "thoughts joined" — which is also its
word for *language*.

Its whole vocabulary is built from about 130 **iconemes**: one-syllable
units with broad meanings (*tol* WATER, *don* SEE, *xel* BEGIN) combined
head-first into words (*tolden*, WATER + PATH, "river"). Every iconeme is
one CV, CVn or CVl syllable and every word is stressed on its first syllable,
so anything heard or written splits into words and iconemes in exactly
one way.

> *yun xelwon, salce hi gi sal za zelbal mul za jon.*
>
> In the beginning, God made the sky and the earth.

## Files

- **[design.md](design.md)** — why the language is shaped this way, and
  open issues
- **[grammar.md](grammar.md)** — sounds, writing, words, sentences,
  numbers
- **[iconemes.md](iconemes.md)** — the iconeme dictionary (generated)
- **[lexicon.md](lexicon.md)** — compound words in settled use
- **[genesis.md](genesis.md)** — Genesis 1:1–10, with notes
- **[concepts.txt](concepts.txt)** — the concept list the iconemes are
  assigned from

## Tooling

`tools/yamul.sl` is written in [slate](https://slatelang.dev). Run it
from the repository root:

```
slate tools/yamul.sl gen              assign forms, write iconemes.md
slate tools/yamul.sl split WORD...    split and gloss words
slate tools/yamul.sl check [FILE...]  verify lexicon.md and the texts
                                      (grammar.md and genesis.md by default)
slate tools/yamul.sl respell OLD FILE...
                                      after the forms change, rewrite the
                                      yamul words in FILEs from OLD (a copy
                                      of the previous iconemes.md)
slate tools/yamul.sl relex            spell every lexicon word from the
                                      composition its row names
```
