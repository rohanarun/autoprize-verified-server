namespace Autoprize

def PD2CompressCompSidechanPad2ValidRef (outLen dist : Nat) : Bool := decide (0 < dist ∧ dist ≤ outLen)

def Statement : Prop :=
  ∀ o d : Nat, PD2CompressCompSidechanPad2ValidRef o d = true → 0 < d ∧ d ≤ o ∧ o - d < o

end Autoprize
