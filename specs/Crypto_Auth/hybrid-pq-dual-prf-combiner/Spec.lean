namespace Autoprize

structure HybridInput where
  ssClassical : Nat
  ssPQ        : Nat
  ctClassical : Nat
  ctPQ        : Nat
  pkPQ        : Nat
  context     : Nat
  deriving DecidableEq

def combine (kdf : Nat -> Nat -> Nat) (h : HybridInput) : Nat :=
  let s1 := kdf h.ssClassical h.ssPQ
  let s2 := kdf h.ctClassical h.ctPQ
  let s3 := kdf h.pkPQ h.context
  kdf (kdf s1 s2) s3

def Statement : Prop :=
  ∀ (kdf : Nat -> Nat -> Nat),
    (∀ a1 b1 a2 b2, kdf a1 b1 = kdf a2 b2 -> a1 = a2 ∧ b1 = b2) ->
    ∀ x y : HybridInput, combine kdf x = combine kdf y -> x = y

end Autoprize
