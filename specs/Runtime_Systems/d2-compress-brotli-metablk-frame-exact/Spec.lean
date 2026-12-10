namespace Autoprize

def PD2CompressBrotliMetablk7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressBrotliMetablk7FinishOk d e = true → d = e

end Autoprize
