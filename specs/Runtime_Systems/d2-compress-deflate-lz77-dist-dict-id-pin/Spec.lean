namespace Autoprize

def PD2CompressDeflateLz77Dist8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressDeflateLz77Dist8DictOk a b = false

end Autoprize
