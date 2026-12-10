namespace Autoprize

def PD2CompressHttpCeChain8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressHttpCeChain8DictOk a b = false

end Autoprize
