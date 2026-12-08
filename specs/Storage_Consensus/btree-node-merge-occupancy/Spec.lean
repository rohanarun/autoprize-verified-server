namespace Autoprize

def ValidOccupancy (t k : Nat) : Prop :=
  t - 1 ≤ k ∧ k ≤ 2 * t - 1

def mergedKeyCount (t : Nat) : Nat :=
  (t - 2) + 1 + (t - 1)

def Statement : Prop :=
  ∀ t : Nat,
    t ≥ 2 →
    ValidOccupancy t (mergedKeyCount t)

end Autoprize