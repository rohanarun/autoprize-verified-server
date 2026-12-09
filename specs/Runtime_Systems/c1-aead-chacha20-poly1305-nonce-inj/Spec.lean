namespace Autoprize

structure PChacha20Poly13050State where
  iv : Nat
  seq : Nat
  limit : Nat

def PChacha20Poly13050Nonce (iv seq : Nat) : Nat := iv * 3073 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 3073 → s2 < 3073 →
    PChacha20Poly13050Nonce iv s1 = PChacha20Poly13050Nonce iv s2 → s1 = s2

end Autoprize
