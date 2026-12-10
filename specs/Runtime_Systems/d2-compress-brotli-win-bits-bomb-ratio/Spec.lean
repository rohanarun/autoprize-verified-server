namespace Autoprize

def PD2CompressBrotliWinBits0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 24)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressBrotliWinBits0RatioOk c d = true → d ≤ c * 24

end Autoprize
