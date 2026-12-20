---- MODULE Contract ----
\* sync: d71602c5af0e7cef352e7bdd14798cb6d108b1bb
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d71602c
\* anchor accepted: verification/model.k:5@d71602c
\* anchor post: verification/model.k:5@d71602c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7}
Observed == {3,5,7}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d71602c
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
