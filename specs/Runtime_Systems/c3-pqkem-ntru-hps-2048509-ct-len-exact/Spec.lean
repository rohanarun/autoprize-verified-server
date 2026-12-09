namespace Autoprize

def PNtruHps20485099CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PNtruHps20485099CtLen u1 v ≤ PNtruHps20485099CtLen u2 v

end Autoprize
