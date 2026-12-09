namespace Autoprize

structure PSshChachaAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PSshChachaAead6Encode (k : PSshChachaAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PSshChachaAead6KeyId, k1.isServer ≠ k2.isServer →
    PSshChachaAead6Encode k1 ≠ PSshChachaAead6Encode k2

end Autoprize
