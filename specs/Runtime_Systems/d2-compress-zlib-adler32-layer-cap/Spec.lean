namespace Autoprize

def PD2CompressZlibAdler325LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressZlibAdler325LayerOk l = false

end Autoprize
