namespace Autoprize

structure HkdfLabel where
  outLen : Nat
  label : List Nat
  context : List Nat
deriving DecidableEq

def encodeHkdfLabel (h : HkdfLabel) : List Nat :=
  h.outLen :: (h.label.length :: h.label) ++ (h.context.length :: h.context)

def Statement : Prop :=
  ∀ h1 h2 : HkdfLabel,
    encodeHkdfLabel h1 = encodeHkdfLabel h2 →
    h1 = h2

end Autoprize