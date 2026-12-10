namespace Autoprize

def PD2CompressBrotliMetablk5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressBrotliMetablk5LayerOk l = false

end Autoprize
