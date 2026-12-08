namespace Autoprize

def ValidOccupancy (t k : Nat) : Prop :=
  t - 1 ≤ k ∧ k ≤ 2 * t - 1

def Statement : Prop :=
  ∀ t s : Nat,
    t ≥ 2 →
    t ≤ s →
    s ≤ 2 * t - 1 →
    ValidOccupancy t ((t - 2) + 1) ∧
    ValidOccupancy t (s - 1) ∧
    ((t - 2) + 1) + (s - 1) = (t - 2) + s

end Autoprize