# paraphrase

Thesaurus-based paraphraser

Replaces each word that has a thesaurus entry with its synonym, leaving all other words alone. It also reports how many words were changed. This is the core of paraphraser1.pl.

Based on: Philosophy repo paraphraser1.pl, Computational English

## Usage

```prolog
?- consult('paraphrase.pl').

?- run([], Out).
Out = []-0.

?- run([the], Out).
Out = [the]-0.

?- run([big,idea], Out).
Out = [large,notion]-2.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `paraphrase.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
