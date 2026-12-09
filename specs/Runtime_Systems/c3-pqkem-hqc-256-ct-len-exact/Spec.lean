namespace Autoprize

def PHqc2569CtLen (uLen vLen : Nat) : Nat := 4 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PHqc2569CtLen u1 v ≤ PHqc2569CtLen u2 v

end Autoprize
