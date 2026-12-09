namespace Autoprize

def PX25519Sntrup7617PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PX25519Sntrup7617MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PX25519Sntrup7617PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PX25519Sntrup7617PolyBytes deg b ≤ PX25519Sntrup7617MatBytes deg b

end Autoprize
