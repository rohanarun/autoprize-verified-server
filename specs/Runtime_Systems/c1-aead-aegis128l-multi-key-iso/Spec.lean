namespace Autoprize

structure PAegis128l6KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAegis128l6Encode (k : PAegis128l6KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAegis128l6KeyId, k1.isServer ≠ k2.isServer →
    PAegis128l6Encode k1 ≠ PAegis128l6Encode k2

end Autoprize
