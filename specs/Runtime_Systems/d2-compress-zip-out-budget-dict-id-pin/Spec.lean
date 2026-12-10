namespace Autoprize

def PD2CompressZipOutBudget8DictOk (frameId expectedId : Nat) : Bool := decide (frameId = expectedId)

def Statement : Prop :=
  ∀ a b : Nat, a ≠ b → PD2CompressZipOutBudget8DictOk a b = false

end Autoprize
