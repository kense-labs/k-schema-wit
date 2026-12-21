---- MODULE Contract ----
\* sync: 71d2b4632a1aeb4c6da71710ef324556ee30ad4c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@71d2b46
\* anchor accepted: verification/model.k:5@71d2b46
\* anchor post: verification/model.k:5@71d2b46
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {16}
Observed == {16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@71d2b46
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
