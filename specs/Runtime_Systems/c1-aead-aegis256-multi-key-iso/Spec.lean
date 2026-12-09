namespace Autoprize

structure PAegis2566KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PAegis2566Encode (k : PAegis2566KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PAegis2566KeyId, k1.isServer ≠ k2.isServer →
    PAegis2566Encode k1 ≠ PAegis2566Encode k2

end Autoprize
