namespace Autoprize

def PD2CompressCompSidechanPad8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressCompSidechanPad8DictOk a b = false

end Autoprize
