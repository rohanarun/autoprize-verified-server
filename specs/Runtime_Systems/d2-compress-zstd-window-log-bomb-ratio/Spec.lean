namespace Autoprize

def PD2CompressZstdWindowLog0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 27)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressZstdWindowLog0RatioOk c d = true → d ≤ c * 27

end Autoprize
