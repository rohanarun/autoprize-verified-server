namespace Autoprize

def Statement : Prop :=
  ∀ n p1 p2 : Nat, p1 + p2 ≤ n → ¬ (2 * p1 > n ∧ 2 * p2 > n)

end Autoprize
