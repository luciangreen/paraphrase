% Machine-checked lemmas for paraphrase: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(same_length).
lemma_name(count_is_hamming).
lemma_name(idempotent_on_output).

lemma(same_length, Ws, Out-_) :- length(Ws, N), length(Out, N).
lemma(count_is_hamming, Ws, Out-K) :- foldl(diff, Ws, Out, 0, K).
lemma(idempotent_on_output, _, Out-_) :- run(Out, Out2-K2), Out2 == Out, K2 =:= 0.
diff(A, B, N0, N) :- ( A == B -> N = N0 ; N is N0 + 1 ).
