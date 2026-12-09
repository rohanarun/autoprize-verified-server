namespace Autoprize

def PX25519Mlkem7689CtLen (uLen vLen : Nat) : Nat := 3 * uLen + vLen

def Statement : Prop :=
  ∀ u1 u2 v : Nat, u1 ≤ u2 → PX25519Mlkem7689CtLen u1 v ≤ PX25519Mlkem7689CtLen u2 v

end Autoprize
