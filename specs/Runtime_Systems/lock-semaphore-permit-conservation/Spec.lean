namespace Autoprize

structure SemState where
  cap : Nat
  available : Nat
  held : Nat

inductive SemStep : SemState → SemState → Prop
  | acquire (s : SemState) (k : Nat) (h : k ≤ s.available) :
      SemStep s ⟨s.cap, s.available - k, s.held + k⟩
  | release (s : SemState) (k : Nat) (h : k ≤ s.held) :
      SemStep s ⟨s.cap, s.available + k, s.held - k⟩

inductive SemReach : SemState → SemState → Prop
  | refl (s : SemState) : SemReach s s
  | step {s1 s2 s3 : SemState} : SemReach s1 s2 → SemStep s2 s3 → SemReach s1 s3

def Statement : Prop :=
  ∀ (c : Nat) (s : SemState),
    SemReach ⟨c, c, 0⟩ s →
    s.cap = c ∧ s.available + s.held = c ∧ s.held ≤ c

end Autoprize