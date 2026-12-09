namespace Autoprize

structure POcb3Aes2560State where
  iv : Nat
  seq : Nat
  limit : Nat

def POcb3Aes2560Nonce (iv seq : Nat) : Nat := iv * 3073 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3073 → s2 < 3073 →
    POcb3Aes2560Nonce iv s1 = POcb3Aes2560Nonce iv s2 → s1 = s2

end Autoprize
