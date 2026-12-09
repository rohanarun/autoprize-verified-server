namespace Autoprize

def PMlKem5127PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PMlKem5127MatBytes (deg bytesPerCoeff : Nat) : Nat := 2 * 2 * PMlKem5127PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PMlKem5127PolyBytes deg b ≤ PMlKem5127MatBytes deg b

end Autoprize
