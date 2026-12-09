namespace Autoprize

structure PAes128Ccm86KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAes128Ccm86Encode (k : PAes128Ccm86KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAes128Ccm86KeyId, k1.isServer ≠ k2.isServer →
    PAes128Ccm86Encode k1 ≠ PAes128Ccm86Encode k2

end Autoprize
