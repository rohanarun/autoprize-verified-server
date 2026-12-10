namespace Autoprize

def PD2CompressHttpCeChain0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 3)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressHttpCeChain0RatioOk c d = true → d ≤ c * 3

end Autoprize
