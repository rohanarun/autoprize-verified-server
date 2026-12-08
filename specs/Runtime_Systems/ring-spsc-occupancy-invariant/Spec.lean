namespace Autoprize

structure SpscState where
  cap : Nat
  head : Nat
  tail : Nat

inductive SpscStep : SpscState → SpscState → Prop
  | push (s : SpscState) (hSpace : s.tail - s.head < s.cap) :
      SpscStep s ⟨s.cap, s.head, s.tail + 1⟩
  | pop (s : SpscState) (hNonEmpty : s.head < s.tail) :
      SpscStep s ⟨s.cap, s.head + 1, s.tail⟩

inductive SpscReach : SpscState → SpscState → Prop
  | refl (s : SpscState) : SpscReach s s
  | step {s1 s2 s3 : SpscState} : SpscReach s1 s2 → SpscStep s2 s3 → SpscReach s1 s3

def Statement : Prop :=
  ∀ (cap : Nat) (s : SpscState),
    SpscReach ⟨cap, 0, 0⟩ s →
    s.cap = cap ∧ s.head ≤ s.tail ∧ s.tail - s.head ≤ cap

end Autoprize