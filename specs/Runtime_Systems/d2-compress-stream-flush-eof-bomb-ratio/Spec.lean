namespace Autoprize

def PD2CompressStreamFlushEof0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 4096)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressStreamFlushEof0RatioOk c d = true → d ≤ c * 4096

end Autoprize
