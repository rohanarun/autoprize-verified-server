namespace Autoprize

def PD2CompressZstdFseTable0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 12)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressZstdFseTable0RatioOk c d = true → d ≤ c * 12

end Autoprize
