namespace Autoprize

def PX25519Mlkem7687PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PX25519Mlkem7687MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PX25519Mlkem7687PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PX25519Mlkem7687PolyBytes deg b ≤ PX25519Mlkem7687MatBytes deg b

end Autoprize
