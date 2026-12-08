namespace Autoprize

def genBlocks (blockFn : Nat → List UInt8) : Nat → List UInt8
  | 0 => []
  | n + 1 => genBlocks blockFn n ++ blockFn (n + 1)

def hkdfExpand (blockFn : Nat → List UInt8) (hlen L : Nat) : List UInt8 :=
  (genBlocks blockFn ((L + hlen - 1) / hlen)).take L

def Statement : Prop :=
  ∀ (blockFn : Nat → List UInt8) (hlen L1 L2 : Nat),
    0 < hlen →
    (∀ i, (blockFn i).length = hlen) →
    L1 ≤ L2 →
    (hkdfExpand blockFn hlen L2).take L1 = hkdfExpand blockFn hlen L1

end Autoprize