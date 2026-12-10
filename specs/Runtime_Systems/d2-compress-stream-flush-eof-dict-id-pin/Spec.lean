namespace Autoprize

def PD2CompressStreamFlushEof8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressStreamFlushEof8DictOk a b = false

end Autoprize
