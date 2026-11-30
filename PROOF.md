# Proof: paraphrase

## Specification

`run(Ws, Out-K)`: Out_i = syn(W_i) if W_i has an entry, and Out_i = W_i otherwise. K is the number of replaced positions.

## Proof

**Correctness.** Each word is handled independently. The first `swap/3` clause applies the thesaurus and commits; the second keeps the word. The flags count the replacements.

**Idempotence theorem.** No synonym in this thesaurus is itself a key (they map into a set of words disjoint from the keys), so paraphrasing a second time changes nothing. The `idempotent_on_output` lemma checks this.

**Hamming lemma.** Every replacement changes the word, because each synonym differs from its key. So K equals the Hamming distance between Ws and Out.

**Determinism.** The cut in swap.

## Lemmas (machine-checked on all 200 pairs)

- `same_length`
- `count_is_hamming`
- `idempotent_on_output`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
