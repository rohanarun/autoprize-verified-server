namespace Autoprize

def relToAbs (base r : Nat) : Nat := base - 1 - r
def postBaseToAbs (base p : Nat) : Nat := base + p

def Statement : Prop :=
  (∀ (base r : Nat), r < base → relToAbs base r < base) ∧
  (∀ (base r p : Nat), r < base → relToAbs base r ≠ postBaseToAbs base p) ∧
  (∀ (base r1 r2 : Nat), r1 < base → r2 < base → relToAbs base r1 = relToAbs base r2 → r1 = r2) ∧
  (∀ (base p1 p2 : Nat), postBaseToAbs base p1 = postBaseToAbs base p2 → p1 = p2)

end Autoprize
