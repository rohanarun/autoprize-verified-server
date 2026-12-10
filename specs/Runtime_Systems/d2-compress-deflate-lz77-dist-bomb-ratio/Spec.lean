namespace Autoprize

def PD2CompressDeflateLz77Dist0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 32768)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressDeflateLz77Dist0RatioOk c d = true → d ≤ c * 32768

end Autoprize
