namespace Autoprize

def PKyberFoTransform9CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PKyberFoTransform9CtLen u1 v ≤ PKyberFoTransform9CtLen u2 v

end Autoprize
