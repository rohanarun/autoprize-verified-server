namespace Autoprize

def PD2CompressLz4BlockBounds5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressLz4BlockBounds5LayerOk l = false

end Autoprize
