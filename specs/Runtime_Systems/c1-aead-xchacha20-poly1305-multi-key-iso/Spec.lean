namespace Autoprize

structure PXchacha20Poly13056KeyId where
  isServer : Bool
  epoch : Nat
  seq : Nat

def PXchacha20Poly13056Encode (k : PXchacha20Poly13056KeyId) : Nat :=
  (k.seq * 2 + (if k.isServer then 1 else 0))

def Statement : Prop :=
  ∀ k1 k2 : PXchacha20Poly13056KeyId, k1.isServer ≠ k2.isServer →
    PXchacha20Poly13056Encode k1 ≠ PXchacha20Poly13056Encode k2

end Autoprize
