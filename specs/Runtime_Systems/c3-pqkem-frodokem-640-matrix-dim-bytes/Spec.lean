namespace Autoprize

def PFrodokem6407PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PFrodokem6407MatBytes (deg bytesPerCoeff : Nat) : Nat := 8 * 8 * PFrodokem6407PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PFrodokem6407PolyBytes deg b ≤ PFrodokem6407MatBytes deg b

end Autoprize
