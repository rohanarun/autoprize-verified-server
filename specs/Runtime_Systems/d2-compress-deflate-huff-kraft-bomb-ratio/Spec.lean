namespace Autoprize

def PD2CompressDeflateHuffKraft0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 15)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressDeflateHuffKraft0RatioOk c d = true → d ≤ c * 15

end Autoprize
