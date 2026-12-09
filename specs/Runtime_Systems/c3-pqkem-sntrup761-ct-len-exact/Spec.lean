namespace Autoprize

def PSntrup7619CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PSntrup7619CtLen u1 v ≤ PSntrup7619CtLen u2 v

end Autoprize
