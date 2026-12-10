namespace Autoprize

def PD2CompressDeflateBlkFinal7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressDeflateBlkFinal7FinishOk d e = true → d = e

end Autoprize
