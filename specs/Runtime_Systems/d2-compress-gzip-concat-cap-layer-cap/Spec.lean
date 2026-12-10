namespace Autoprize

def PD2CompressGzipConcatCap5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressGzipConcatCap5LayerOk l = false

end Autoprize
