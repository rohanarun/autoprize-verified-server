namespace Autoprize

def PD2CompressDeflateHuffKraft7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressDeflateHuffKraft7FinishOk d e = true → d = e

end Autoprize
