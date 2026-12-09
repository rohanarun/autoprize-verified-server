namespace Autoprize

def PHqc1287PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PHqc1287MatBytes (deg bytesPerCoeff : Nat) : Nat := 2 * 2 * PHqc1287PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PHqc1287PolyBytes deg b ≤ PHqc1287MatBytes deg b

end Autoprize
