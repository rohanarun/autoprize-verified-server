namespace Autoprize

def PD2CompressZlibAdler320RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 31)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressZlibAdler320RatioOk c d = true → d ≤ c * 31

end Autoprize
