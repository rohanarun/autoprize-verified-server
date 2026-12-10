namespace Autoprize

def PD2CompressBrotliMetablk0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 65536)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressBrotliMetablk0RatioOk c d = true → d ≤ c * 65536

end Autoprize
