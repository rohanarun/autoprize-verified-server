namespace Autoprize

def PD2CompressZipOutBudget5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressZipOutBudget5LayerOk l = false

end Autoprize
