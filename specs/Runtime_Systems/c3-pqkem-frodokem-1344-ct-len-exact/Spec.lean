namespace Autoprize

def PFrodokem13449CtLen (uLen vLen : Nat) : Nat := 12 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PFrodokem13449CtLen u1 v ≤ PFrodokem13449CtLen u2 v

end Autoprize
