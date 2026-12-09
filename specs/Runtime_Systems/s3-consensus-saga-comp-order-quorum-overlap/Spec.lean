namespace Autoprize

def Statement : Prop :=
  ∀ n q a b : Nat, 2 * q > n → q ≤ a → q ≤ b → a ≤ n → b ≤ n → a + b > n

end Autoprize
