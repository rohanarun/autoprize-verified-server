namespace Autoprize

def PD2CompressGzipConcatCap0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 16)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressGzipConcatCap0RatioOk c d = true → d ≤ c * 16

end Autoprize
