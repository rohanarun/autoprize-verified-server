namespace Autoprize

def ValidOccupancy (t k : Nat) : Prop :=
  t - 1 ≤ k ∧ k ≤ 2 * t - 1

def splitLeftKeys (t : Nat) : Nat := t
def splitRightKeys (t : Nat) : Nat := t - 1

def Statement : Prop :=
  ∀ t : Nat,
    t ≥ 2 →
    ValidOccupancy t (splitLeftKeys t) ∧
    ValidOccupancy t (splitRightKeys t) ∧
    splitLeftKeys t + 1 + splitRightKeys t = 2 * t

end Autoprize