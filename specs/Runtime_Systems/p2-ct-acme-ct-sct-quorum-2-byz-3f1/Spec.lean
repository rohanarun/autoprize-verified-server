namespace Autoprize

def Statement : Prop :=
  ∀ f a b : Nat, 2 * f + 1 ≤ a → 2 * f + 1 ≤ b → a ≤ 3 * f + 1 → b ≤ 3 * f + 1 →
    a + b ≥ (3 * f + 1) + (f + 1)

end Autoprize
