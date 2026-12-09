namespace Autoprize

def PFrodokem13447PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PFrodokem13447MatBytes (deg bytesPerCoeff : Nat) : Nat := 12 * 12 * PFrodokem13447PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PFrodokem13447PolyBytes deg b ≤ PFrodokem13447MatBytes deg b

end Autoprize
