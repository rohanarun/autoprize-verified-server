namespace Autoprize

def PHqc1929CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PHqc1929CtLen u1 v ≤ PHqc1929CtLen u2 v

end Autoprize
