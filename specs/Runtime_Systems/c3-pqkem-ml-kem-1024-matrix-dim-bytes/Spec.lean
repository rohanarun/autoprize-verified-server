namespace Autoprize

def PMlKem10247PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PMlKem10247MatBytes (deg bytesPerCoeff : Nat) : Nat := 4 * 4 * PMlKem10247PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PMlKem10247PolyBytes deg b ≤ PMlKem10247MatBytes deg b

end Autoprize
