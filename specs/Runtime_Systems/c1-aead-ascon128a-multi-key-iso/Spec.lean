namespace Autoprize

structure PAscon128a6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAscon128a6Encode (k : PAscon128a6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAscon128a6KeyId, k1.isServer ≠ k2.isServer →
    PAscon128a6Encode k1 ≠ PAscon128a6Encode k2

end Autoprize
