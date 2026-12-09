namespace Autoprize

structure PXchacha20Poly13050State where
  iv : Nat
  seq : Nat
  limit : Nat

def PXchacha20Poly13050Nonce (iv seq : Nat) : Nat := iv * 6145 + seq

def Statement : Prop :=
  ∀ iv s1 s2 : Nat, s1 < 6145 → s2 < 6145 →
    PXchacha20Poly13050Nonce iv s1 = PXchacha20Poly13050Nonce iv s2 → s1 = s2

end Autoprize
