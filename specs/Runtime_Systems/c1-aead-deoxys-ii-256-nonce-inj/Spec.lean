namespace Autoprize

structure PDeoxysIi2560State where
  iv : Nat
  seq : Nat
  limit : Nat

def PDeoxysIi2560Nonce (iv seq : Nat) : Nat := iv * 3841 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3841 → s2 < 3841 →
    PDeoxysIi2560Nonce iv s1 = PDeoxysIi2560Nonce iv s2 → s1 = s2

end Autoprize
