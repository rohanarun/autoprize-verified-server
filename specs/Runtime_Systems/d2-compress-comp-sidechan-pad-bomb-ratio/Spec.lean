namespace Autoprize

def PD2CompressCompSidechanPad0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 64)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressCompSidechanPad0RatioOk c d = true → d ≤ c * 64

end Autoprize
