namespace Autoprize

def PD2CompressZipBombRatio0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 100)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressZipBombRatio0RatioOk c d = true → d ≤ c * 100

end Autoprize
