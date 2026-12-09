namespace Autoprize

def PSecp384r1Mlkem10249CtLen (uLen vLen : Nat) : Nat := 4 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PSecp384r1Mlkem10249CtLen u1 v ≤ PSecp384r1Mlkem10249CtLen u2 v

end Autoprize
