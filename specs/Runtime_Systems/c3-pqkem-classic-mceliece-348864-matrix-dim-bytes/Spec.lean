namespace Autoprize

def PClassicMceliece3488647PolyBytes (deg bytesPerCoeff : Nat) : Nat := deg * bytesPerCoeff
def PClassicMceliece3488647MatBytes (deg bytesPerCoeff : Nat) : Nat := 4 * 4 * PClassicMceliece3488647PolyBytes deg bytesPerCoeff

def Statement : Prop :=
  ∀ deg b : Nat, 0 < deg → 0 < b →
    PClassicMceliece3488647PolyBytes deg b ≤ PClassicMceliece3488647MatBytes deg b

end Autoprize
