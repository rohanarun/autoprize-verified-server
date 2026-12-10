namespace Autoprize

def PD2CompressZstdFrameSize0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 65536)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressZstdFrameSize0RatioOk c d = true → d ≤ c * 65536

end Autoprize
