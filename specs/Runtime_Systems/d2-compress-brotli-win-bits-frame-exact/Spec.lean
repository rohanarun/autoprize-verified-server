namespace Autoprize

def PD2CompressBrotliWinBits7FinishOk (decoded declared : Nat) : Bool := decide (decoded = declared)

def Statement : Prop :=
  ∀ d e : Nat, PD2CompressBrotliWinBits7FinishOk d e = true → d = e

end Autoprize
