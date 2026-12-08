namespace Autoprize

structure DequeState where
  top : Nat
  bottom : Nat
  pushed : Nat
  popped : Nat
  stolen : Nat

inductive DequeStep : DequeState → DequeState → Prop
  | push (s : DequeState) :
      DequeStep s ⟨s.top, s.bottom + 1, s.pushed + 1, s.popped, s.stolen⟩
  | pop (s : DequeState) (h : s.top < s.bottom) :
      DequeStep s ⟨s.top, s.bottom - 1, s.pushed, s.popped + 1, s.stolen⟩
  | steal (s : DequeState) (h : s.top < s.bottom) :
      DequeStep s ⟨s.top + 1, s.bottom, s.pushed, s.popped, s.stolen + 1⟩

inductive DequeReach : DequeState → DequeState → Prop
  | refl (s : DequeState) : DequeReach s s
  | step {s1 s2 s3 : DequeState} : DequeReach s1 s2 → DequeStep s2 s3 → DequeReach s1 s3

def Statement : Prop :=
  ∀ s : DequeState,
    DequeReach ⟨0, 0, 0, 0, 0⟩ s →
    s.top ≤ s.bottom ∧ (s.bottom - s.top) + s.popped + s.stolen = s.pushed

end Autoprize