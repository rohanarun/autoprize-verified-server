namespace Autoprize

def PHqc1927PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PHqc1927MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PHqc1927PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PHqc1927PolyBytes deg b ≤ PHqc1927MatBytes deg b

end Autoprize
