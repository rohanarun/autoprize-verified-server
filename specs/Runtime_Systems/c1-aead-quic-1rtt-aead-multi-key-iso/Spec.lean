namespace Autoprize

structure PQuic1rttAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PQuic1rttAead6Encode (k : PQuic1rttAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PQuic1rttAead6KeyId, k1.isServer ≠ k2.isServer →
    PQuic1rttAead6Encode k1 ≠ PQuic1rttAead6Encode k2

end Autoprize
