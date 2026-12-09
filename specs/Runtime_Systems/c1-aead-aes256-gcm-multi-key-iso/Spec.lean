namespace Autoprize

structure PAes256Gcm6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAes256Gcm6Encode (k : PAes256Gcm6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAes256Gcm6KeyId, k1.isServer ≠ k2.isServer →
    PAes256Gcm6Encode k1 ≠ PAes256Gcm6Encode k2

end Autoprize
