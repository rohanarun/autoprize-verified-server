namespace Autoprize

def PD2CompressLz4BlockBounds0RatioOk (comp decomp : Nat) : Bool := decide (decomp ≤ comp * 65536)

def Statement : Prop :=
  ∀ c d : Nat, PD2CompressLz4BlockBounds0RatioOk c d = true → d ≤ c * 65536

end Autoprize
