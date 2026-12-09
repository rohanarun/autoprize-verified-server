namespace Autoprize

def PNtruHps20485097PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PNtruHps20485097MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PNtruHps20485097PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PNtruHps20485097PolyBytes deg b ≤ PNtruHps20485097MatBytes deg b

end Autoprize
