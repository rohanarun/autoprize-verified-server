namespace Autoprize

def PSecp256r1Mlkem7687PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PSecp256r1Mlkem7687MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PSecp256r1Mlkem7687PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PSecp256r1Mlkem7687PolyBytes deg b ≤ PSecp256r1Mlkem7687MatBytes deg b

end Autoprize
