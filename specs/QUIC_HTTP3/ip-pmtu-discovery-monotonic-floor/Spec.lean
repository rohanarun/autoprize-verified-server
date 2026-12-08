namespace Autoprize

structure PmtuState where
  minMtu : Nat
  pmtu : Nat
  deriving DecidableEq, Repr

inductive PmtuStep : PmtuState → PmtuState → Prop where
  | recvPtb (s : PmtuState) (reportedMtu : Nat) :
      PmtuStep s { s with pmtu := max s.minMtu (min s.pmtu reportedMtu) }

inductive PmtuReach : PmtuState → PmtuState → Prop where
  | refl (s : PmtuState) : PmtuReach s s
  | step {s1 s2 s3 : PmtuState} : PmtuStep s1 s2 → PmtuReach s2 s3 → PmtuReach s1 s3

def Statement : Prop :=
  ∀ s0 s1 : PmtuState,
    s0.minMtu ≤ s0.pmtu →
    PmtuReach s0 s1 →
    s1.minMtu = s0.minMtu ∧ s1.minMtu ≤ s1.pmtu ∧ s1.pmtu ≤ s0.pmtu

end Autoprize