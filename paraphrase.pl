%% paraphrase - Thesaurus-based paraphraser
%% Based on: Philosophy repo paraphraser1.pl, Computational English
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Words, Out-Changed) :- maplist(swap, Words, Out, Flags), sum_list(Flags, Changed).

swap(W, S, 1) :- syn(W, S), !.
swap(W, W, 0).

syn(big, large).  syn(quick, fast). syn(happy, glad). syn(begin, start).
syn(show, display). syn(help, assist). syn(idea, notion).
