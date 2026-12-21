---- MODULE Contract ----
\* sync: 81f58bc25f2f1c36378616ae78180d6ab445bd04
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@81f58bc
\* anchor accepted: verification/model.k:5@81f58bc
\* anchor post: verification/model.k:5@81f58bc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {15,23}
Observed == {15,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@81f58bc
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
