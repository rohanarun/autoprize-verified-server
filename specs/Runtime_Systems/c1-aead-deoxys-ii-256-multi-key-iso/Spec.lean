namespace Autoprize

structure PDeoxysIi2566KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PDeoxysIi2566Encode (k : PDeoxysIi2566KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PDeoxysIi2566KeyId, k1.isServer ≠ k2.isServer →
    PDeoxysIi2566Encode k1 ≠ PDeoxysIi2566Encode k2

end Autoprize
