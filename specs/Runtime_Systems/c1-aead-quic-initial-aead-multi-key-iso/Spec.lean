namespace Autoprize

structure PQuicInitialAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PQuicInitialAead6Encode (k : PQuicInitialAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PQuicInitialAead6KeyId, k1.isServer ≠ k2.isServer →
    PQuicInitialAead6Encode k1 ≠ PQuicInitialAead6Encode k2

end Autoprize
