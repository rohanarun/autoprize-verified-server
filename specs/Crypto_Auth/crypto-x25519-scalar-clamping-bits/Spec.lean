namespace Autoprize

def clampLow (b0 : UInt8) : UInt8 := b0 &&& 248
def clampHigh (b31 : UInt8) : UInt8 := (b31 &&& 127) ||| 64

def Statement : Prop :=
  ∀ b0 b31 : UInt8,
    (clampLow b0).toNat % 8 = 0 ∧
    64 ≤ (clampHigh b31).toNat ∧
    (clampHigh b31).toNat < 128

end Autoprize