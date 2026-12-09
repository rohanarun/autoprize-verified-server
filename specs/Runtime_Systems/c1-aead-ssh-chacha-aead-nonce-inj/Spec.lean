namespace Autoprize

structure PSshChachaAead0State where
  iv : Nat
  seq : Nat
  limit : Nat

def PSshChachaAead0Nonce (iv seq : Nat) : Nat := iv * 2049 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 2049 → s2 < 2049 →
    PSshChachaAead0Nonce iv s1 = PSshChachaAead0Nonce iv s2 → s1 = s2

end Autoprize
