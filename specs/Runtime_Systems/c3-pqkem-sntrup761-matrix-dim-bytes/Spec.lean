namespace Autoprize

def PSntrup7617PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PSntrup7617MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PSntrup7617PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PSntrup7617PolyBytes deg b ≤ PSntrup7617MatBytes deg b

end Autoprize
