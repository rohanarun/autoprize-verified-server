namespace Autoprize

structure PAegis128l0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PAegis128l0Nonce (iv seq : Nat) : Nat := iv * 4097 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 4097 → s2 < 4097 →
    PAegis128l0Nonce iv s1 = PAegis128l0Nonce iv s2 → s1 = s2

end Autoprize
