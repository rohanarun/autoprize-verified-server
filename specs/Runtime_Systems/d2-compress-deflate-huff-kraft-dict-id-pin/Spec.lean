namespace Autoprize

def PD2CompressDeflateHuffKraft8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressDeflateHuffKraft8DictOk a b = false

end Autoprize
