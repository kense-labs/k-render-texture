---- MODULE Contract ----
\* sync: a23175448dbeb7baee835e8f738dcec9d490001f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a231754
\* anchor accepted: verification/model.k:5@a231754
\* anchor post: verification/model.k:5@a231754
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,10}
Observed == {6,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a231754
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
