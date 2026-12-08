namespace Autoprize

structure UringState where
  submitted : Nat
  inFlight : Nat
  cqPending : Nat
  reaped : Nat

inductive UringStep : UringState → UringState → Prop
  | submitSqe (s : UringState) :
      UringStep s ⟨s.submitted + 1, s.inFlight + 1, s.cqPending, s.reaped⟩
  | kernelComplete (s : UringState) (h : s.inFlight > 0) :
      UringStep s ⟨s.submitted, s.inFlight - 1, s.cqPending + 1, s.reaped⟩
  | reapCqe (s : UringState) (h : s.cqPending > 0) :
      UringStep s ⟨s.submitted, s.inFlight, s.cqPending - 1, s.reaped + 1⟩

inductive UringReach : UringState → UringState → Prop
  | refl (s : UringState) : UringReach s s
  | step {s1 s2 s3 : UringState} : UringReach s1 s2 → UringStep s2 s3 → UringReach s1 s3

def Statement : Prop :=
  ∀ s : UringState,
    UringReach ⟨0, 0, 0, 0⟩ s →
    s.submitted = s.inFlight + s.cqPending + s.reaped

end Autoprize