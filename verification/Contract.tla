---- MODULE Contract ----
\* sync: 1227e0e5198f9da45ea84026d356748cd1ee7dda
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1227e0e
\* anchor accepted: verification/model.k:5@1227e0e
\* anchor post: verification/model.k:5@1227e0e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8}
Observed == {3,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1227e0e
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
