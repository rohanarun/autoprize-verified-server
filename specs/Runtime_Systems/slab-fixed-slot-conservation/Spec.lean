namespace Autoprize

structure SlabState where
  total : Nat
  allocated : Nat
  free : Nat

inductive SlabStep : SlabState → SlabState → Prop
  | alloc (s : SlabState) (h : s.free > 0) :
      SlabStep s ⟨s.total, s.allocated + 1, s.free - 1⟩
  | dealloc (s : SlabState) (h : s.allocated > 0) :
      SlabStep s ⟨s.total, s.allocated - 1, s.free + 1⟩
  | resetAll (s : SlabState) :
      SlabStep s ⟨s.total, 0, s.total⟩

inductive SlabReach : SlabState → SlabState → Prop
  | refl (s : SlabState) : SlabReach s s
  | step {s1 s2 s3 : SlabState} : SlabReach s1 s2 → SlabStep s2 s3 → SlabReach s1 s3

def Statement : Prop :=
  ∀ (n : Nat) (s : SlabState),
    SlabReach ⟨n, 0, n⟩ s →
    s.total = n ∧ s.allocated + s.free = n ∧ s.allocated ≤ n

end Autoprize