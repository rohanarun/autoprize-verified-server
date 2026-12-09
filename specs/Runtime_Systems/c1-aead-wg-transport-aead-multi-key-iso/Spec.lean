namespace Autoprize

structure PWgTransportAead6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PWgTransportAead6Encode (k : PWgTransportAead6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PWgTransportAead6KeyId, k1.isServer ≠ k2.isServer →
    PWgTransportAead6Encode k1 ≠ PWgTransportAead6Encode k2

end Autoprize
