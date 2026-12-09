namespace Autoprize

def PHqc2567PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PHqc2567MatBytes (deg bytesPerCoeff : Nat) : Nat := 4 * 4 * PHqc2567PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PHqc2567PolyBytes deg b ≤ PHqc2567MatBytes deg b

end Autoprize
