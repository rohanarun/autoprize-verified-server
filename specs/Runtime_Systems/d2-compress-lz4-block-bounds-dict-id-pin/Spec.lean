namespace Autoprize

def PD2CompressLz4BlockBounds8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressLz4BlockBounds8DictOk a b = false

end Autoprize
