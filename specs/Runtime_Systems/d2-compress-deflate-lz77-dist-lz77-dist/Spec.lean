namespace Autoprize

def PD2CompressDeflateLz77Dist2ValidRef (outLen dist : Nat) : Bool := decide (0 < dist ∧ dist ≤ outLen)

def Statement : Prop :=
  ∀ o d : Nat, PD2CompressDeflateLz77Dist2ValidRef o d = true → 0 < d ∧ d ≤ o ∧ o - d < o

end Autoprize
