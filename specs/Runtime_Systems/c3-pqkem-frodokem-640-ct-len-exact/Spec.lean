namespace Autoprize

def PFrodokem6409CtLen (uLen vLen : Nat) : Nat := 8 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PFrodokem6409CtLen u1 v ≤ PFrodokem6409CtLen u2 v

end Autoprize
