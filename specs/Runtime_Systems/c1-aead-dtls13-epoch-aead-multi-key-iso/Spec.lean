namespace Autoprize

structure PDtls13EpochAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PDtls13EpochAead6Encode (k : PDtls13EpochAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PDtls13EpochAead6KeyId, k1.isServer ≠ k2.isServer →
    PDtls13EpochAead6Encode k1 ≠ PDtls13EpochAead6Encode k2

end Autoprize
