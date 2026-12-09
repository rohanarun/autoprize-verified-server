namespace Autoprize

structure PTls13RecordAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PTls13RecordAead6Encode (k : PTls13RecordAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PTls13RecordAead6KeyId, k1.isServer ≠ k2.isServer →
    PTls13RecordAead6Encode k1 ≠ PTls13RecordAead6Encode k2

end Autoprize
