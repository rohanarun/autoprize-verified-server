namespace Autoprize

def PFrodokem9769CtLen (uLen vLen : Nat) : Nat := 10 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PFrodokem9769CtLen u1 v ≤ PFrodokem9769CtLen u2 v

end Autoprize
