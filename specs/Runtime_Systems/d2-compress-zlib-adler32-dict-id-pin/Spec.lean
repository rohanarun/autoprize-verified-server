namespace Autoprize

def PD2CompressZlibAdler328DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressZlibAdler328DictOk a b = false

end Autoprize
