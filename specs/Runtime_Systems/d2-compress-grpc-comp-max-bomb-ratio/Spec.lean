namespace Autoprize

def PD2CompressGrpcCompMax0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 4194304)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressGrpcCompMax0RatioOk c d = true → d ≤ c * 4194304

end Autoprize
