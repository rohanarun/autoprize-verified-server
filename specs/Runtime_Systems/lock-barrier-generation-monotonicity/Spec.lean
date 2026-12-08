namespace Autoprize

structure BarrierState where
  parties : Nat
  arrived : Nat
  generation : Nat
  totalArrivals : Nat

inductive BarrierStep : BarrierState → BarrierState → Prop
  | arriveWait (s : BarrierState) (hLt : s.arrived + 1 < s.parties) :
      BarrierStep s ⟨s.parties, s.arrived + 1, s.generation, s.totalArrivals + 1⟩
  | arriveRelease (s : BarrierState) (hEq : s.arrived + 1 = s.parties) :
      BarrierStep s ⟨s.parties, 0, s.generation + 1, s.totalArrivals + 1⟩

inductive BarrierReach : BarrierState → BarrierState → Prop
  | refl (s : BarrierState) : BarrierReach s s
  | step {s1 s2 s3 : BarrierState} : BarrierReach s1 s2 → BarrierStep s2 s3 → BarrierReach s1 s3

def Statement : Prop :=
  ∀ (n : Nat) (s : BarrierState),
    n > 0 →
    BarrierReach ⟨n, 0, 0, 0⟩ s →
    s.parties = n ∧ s.arrived < n ∧ s.totalArrivals = s.generation * n + s.arrived

end Autoprize