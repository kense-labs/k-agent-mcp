---- MODULE Contract ----
\* sync: 9c7954a252d206a518bce2af59fff61d919eb9e0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9c7954a
\* anchor accepted: verification/model.k:5@9c7954a
\* anchor post: verification/model.k:5@9c7954a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,9,10,11}
Observed == {8,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9c7954a
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
