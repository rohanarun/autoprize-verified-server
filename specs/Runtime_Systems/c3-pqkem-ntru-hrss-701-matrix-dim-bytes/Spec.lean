namespace Autoprize

def PNtruHrss7017PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PNtruHrss7017MatBytes (deg bytesPerCoeff : Nat) : Nat := 3 * 3 * PNtruHrss7017PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PNtruHrss7017PolyBytes deg b ≤ PNtruHrss7017MatBytes deg b

end Autoprize
