namespace Autoprize

def PHqc1289CtLen (uLen vLen : Nat) : Nat := 2 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PHqc1289CtLen u1 v ≤ PHqc1289CtLen u2 v

end Autoprize
