namespace Autoprize

def PMlKem7687PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PMlKem7687MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PMlKem7687PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PMlKem7687PolyBytes deg b ≤ PMlKem7687MatBytes deg b

end Autoprize
