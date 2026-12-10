namespace Autoprize

def Statement : Prop :=
  ∀ (f g h : Nat → Nat) (x : Nat),
    (∀ a, f a ≤ a) → (∀ a, g a ≤ a) → (∀ a, h a ≤ a) →
    h (g (f x)) ≤ x

end Autoprize
