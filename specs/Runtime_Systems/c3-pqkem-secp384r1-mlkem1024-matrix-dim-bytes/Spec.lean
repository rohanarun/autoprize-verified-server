namespace Autoprize

def PSecp384r1Mlkem10247PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PSecp384r1Mlkem10247MatBytes (deg bytesPerCoeff : Nat) : Nat := 4 * 4 * PSecp384r1Mlkem10247PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PSecp384r1Mlkem10247PolyBytes deg b ≤ PSecp384r1Mlkem10247MatBytes deg b

end Autoprize
