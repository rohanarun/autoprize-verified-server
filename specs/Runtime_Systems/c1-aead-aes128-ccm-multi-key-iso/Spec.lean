namespace Autoprize

structure PAes128Ccm6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAes128Ccm6Encode (k : PAes128Ccm6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAes128Ccm6KeyId, k1.isServer ≠ k2.isServer →
    PAes128Ccm6Encode k1 ≠ PAes128Ccm6Encode k2

end Autoprize
