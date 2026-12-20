---- MODULE Contract ----
\* sync: c6b8ccf3368dbb8cf750625ed32c4e7ce8fd4439
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c6b8ccf
\* anchor accepted: verification/model.k:5@c6b8ccf
\* anchor post: verification/model.k:5@c6b8ccf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {12}
Observed == {12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c6b8ccf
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
