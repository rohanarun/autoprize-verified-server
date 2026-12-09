namespace Autoprize

def PKyberFoTransform7PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PKyberFoTransform7MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PKyberFoTransform7PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PKyberFoTransform7PolyBytes deg b ≤ PKyberFoTransform7MatBytes deg b

end Autoprize
