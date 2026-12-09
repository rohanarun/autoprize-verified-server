namespace Autoprize

def PNtruHrss7019CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PNtruHrss7019CtLen u1 v ≤ PNtruHrss7019CtLen u2 v

end Autoprize
