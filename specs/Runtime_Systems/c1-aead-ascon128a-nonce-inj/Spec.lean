namespace Autoprize

structure PAscon128a0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PAscon128a0Nonce (iv seq : Nat) : Nat := iv * 4097 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 4097 → s2 < 4097 →
    PAscon128a0Nonce iv s1 = PAscon128a0Nonce iv s2 → s1 = s2

end Autoprize
