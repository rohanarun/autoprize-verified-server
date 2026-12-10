namespace Autoprize

def PD2CompressDeflateLz77Dist5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressDeflateLz77Dist5LayerOk l = false

end Autoprize
