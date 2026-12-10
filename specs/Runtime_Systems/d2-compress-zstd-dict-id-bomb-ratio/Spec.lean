namespace Autoprize

def PD2CompressZstdDictId0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 64)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressZstdDictId0RatioOk c d = true → d ≤ c * 64

end Autoprize
