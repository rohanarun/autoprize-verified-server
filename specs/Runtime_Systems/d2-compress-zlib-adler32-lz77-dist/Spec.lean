namespace Autoprize

def PD2CompressZlibAdler322ValidRef (outLen dist : Nat) : Bool := decide (0 < dist ∧ dist ≤ outLen)

def Statement : Prop :=
  ∀ o d : Nat, PD2CompressZlibAdler322ValidRef o d = true → 0 < d ∧ d ≤ o ∧ o - d < o

end Autoprize
