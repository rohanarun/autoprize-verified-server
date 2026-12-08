namespace Autoprize

structure CqGuardState where
  cqCap : Nat
  inFlight : Nat
  cqPending : Nat

inductive CqGuardStep : CqGuardState → CqGuardState → Prop
  | submit (s : CqGuardState) (hRoom : s.inFlight + s.cqPending < s.cqCap) :
      CqGuardStep s ⟨s.cqCap, s.inFlight + 1, s.cqPending⟩
  | complete (s : CqGuardState) (hIn : s.inFlight > 0) :
      CqGuardStep s ⟨s.cqCap, s.inFlight - 1, s.cqPending + 1⟩
  | reap (s : CqGuardState) (hCq : s.cqPending > 0) :
      CqGuardStep s ⟨s.cqCap, s.inFlight, s.cqPending - 1⟩

inductive CqGuardReach : CqGuardState → CqGuardState → Prop
  | refl (s : CqGuardState) : CqGuardReach s s
  | step {s1 s2 s3 : CqGuardState} : CqGuardReach s1 s2 → CqGuardStep s2 s3 → CqGuardReach s1 s3

def Statement : Prop :=
  ∀ (cap : Nat) (s : CqGuardState),
    CqGuardReach ⟨cap, 0, 0⟩ s →
    s.inFlight + s.cqPending ≤ cap ∧ s.cqPending ≤ cap

end Autoprize