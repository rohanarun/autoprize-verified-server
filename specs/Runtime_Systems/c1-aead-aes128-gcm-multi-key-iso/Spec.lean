namespace Autoprize

structure PAes128Gcm6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAes128Gcm6Encode (k : PAes128Gcm6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAes128Gcm6KeyId, k1.isServer ≠ k2.isServer →
    PAes128Gcm6Encode k1 ≠ PAes128Gcm6Encode k2

end Autoprize
