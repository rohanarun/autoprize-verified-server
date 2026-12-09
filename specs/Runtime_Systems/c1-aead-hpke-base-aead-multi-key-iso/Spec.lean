namespace Autoprize

structure PHpkeBaseAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PHpkeBaseAead6Encode (k : PHpkeBaseAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PHpkeBaseAead6KeyId, k1.isServer ≠ k2.isServer →
    PHpkeBaseAead6Encode k1 ≠ PHpkeBaseAead6Encode k2

end Autoprize
