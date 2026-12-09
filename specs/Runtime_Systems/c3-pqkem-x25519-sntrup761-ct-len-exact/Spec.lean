namespace Autoprize

def PX25519Sntrup7619CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PX25519Sntrup7619CtLen u1 v ≤ PX25519Sntrup7619CtLen u2 v

end Autoprize
