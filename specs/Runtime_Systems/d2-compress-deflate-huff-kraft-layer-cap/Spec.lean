namespace Autoprize

def PD2CompressDeflateHuffKraft5LayerOk (layers : Nat) : Bool := decide (layers ≤ 3)

def Statement : Prop :=
  ∀ l : Nat, 3 < l → PD2CompressDeflateHuffKraft5LayerOk l = false

end Autoprize
