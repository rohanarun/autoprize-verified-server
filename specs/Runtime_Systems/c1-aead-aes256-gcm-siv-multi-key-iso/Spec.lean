namespace Autoprize

structure PAes256GcmSiv6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAes256GcmSiv6Encode (k : PAes256GcmSiv6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAes256GcmSiv6KeyId, k1.isServer ≠ k2.isServer →
    PAes256GcmSiv6Encode k1 ≠ PAes256GcmSiv6Encode k2

end Autoprize
