namespace Autoprize

structure KeyAuth where
  token : List Nat
  thumbprint : List Nat
  deriving DecidableEq, Repr

def encodeKeyAuth (ka : KeyAuth) : List Nat :=
  ka.token ++ (0 :: ka.thumbprint)

def noSep (xs : List Nat) : Prop :=
  0 ∉ xs

def Statement : Prop :=
  ∀ (k1 k2 : KeyAuth),
    noSep k1.token →
    noSep k2.token →
    encodeKeyAuth k1 = encodeKeyAuth k2 →
    k1 = k2

end Autoprize
