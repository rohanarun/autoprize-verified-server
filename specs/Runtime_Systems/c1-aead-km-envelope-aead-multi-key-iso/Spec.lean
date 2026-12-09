namespace Autoprize

structure PKmEnvelopeAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PKmEnvelopeAead6Encode (k : PKmEnvelopeAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PKmEnvelopeAead6KeyId, k1.isServer ≠ k2.isServer →
    PKmEnvelopeAead6Encode k1 ≠ PKmEnvelopeAead6Encode k2

end Autoprize
