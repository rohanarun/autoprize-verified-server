namespace Autoprize

def PHpkePqCombiner7PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PHpkePqCombiner7MatBytes (deg bytesPerCoeff : Nat) : Nat := 4 * 4 * PHpkePqCombiner7PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PHpkePqCombiner7PolyBytes deg b ≤ PHpkePqCombiner7MatBytes deg b

end Autoprize
