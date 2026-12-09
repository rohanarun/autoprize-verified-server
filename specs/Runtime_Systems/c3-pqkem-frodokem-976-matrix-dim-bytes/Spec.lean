namespace Autoprize

def PFrodokem9767PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PFrodokem9767MatBytes (deg bytesPerCoeff : Nat) : Nat := 10 * 10 * PFrodokem9767PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PFrodokem9767PolyBytes deg b ≤ PFrodokem9767MatBytes deg b

end Autoprize
