namespace Autoprize

structure POcb3Aes2566KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def POcb3Aes2566Encode (k : POcb3Aes2566KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : POcb3Aes2566KeyId, k1.isServer ≠ k2.isServer →
    POcb3Aes2566Encode k1 ≠ POcb3Aes2566Encode k2

end Autoprize
