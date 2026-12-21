---- MODULE Contract ----
\* sync: f9e0163b2ac2c7e879c95418c8962cf500edff54
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f9e0163
\* anchor accepted: verification/model.k:5@f9e0163
\* anchor post: verification/model.k:5@f9e0163
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,9,10,11}
Observed == {8,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f9e0163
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
