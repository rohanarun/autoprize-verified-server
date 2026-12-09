namespace Autoprize

def PBikeL17PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PBikeL17MatBytes (deg bytesPerCoeff : Nat) : Nat := 2 * 2 * PBikeL17PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PBikeL17PolyBytes deg b ≤ PBikeL17MatBytes deg b

end Autoprize
