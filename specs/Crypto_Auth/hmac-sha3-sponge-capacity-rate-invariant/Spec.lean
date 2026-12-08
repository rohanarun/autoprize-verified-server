namespace Autoprize

inductive Sha3Variant where
  | sha3_224
  | sha3_256
  | sha3_384
  | sha3_512

def digestBits : Sha3Variant → Nat
  | .sha3_224 => 224
  | .sha3_256 => 256
  | .sha3_384 => 384
  | .sha3_512 => 512

def capacityBits (v : Sha3Variant) : Nat := 2 * digestBits v
def rateBits (v : Sha3Variant) : Nat := 1600 - capacityBits v

def Statement : Prop :=
  ∀ v : Sha3Variant,
    rateBits v + capacityBits v = 1600 ∧
    capacityBits v = 2 * digestBits v ∧
    0 < rateBits v ∧
    rateBits v % 64 = 0

end Autoprize