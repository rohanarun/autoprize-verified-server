namespace Autoprize

structure PAegis2560State where
  iv : Nat
  seq : Nat
  limit : Nat

def PAegis2560Nonce (iv seq : Nat) : Nat := iv * 8193 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 8193 → s2 < 8193 →
    PAegis2560Nonce iv s1 = PAegis2560Nonce iv s2 → s1 = s2

end Autoprize
