namespace Autoprize

def chainHash (H : Nat -> Nat -> Nat) : Nat -> List Nat -> Nat
  | acc, [] => acc
  | acc, e :: rest => chainHash H (H acc e) rest

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat),
    (∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 -> a1 = a2 ∧ b1 = b2) ->
    ∀ (root e1 e2 : Nat) (pre suf : List Nat),
      e1 ≠ e2 ->
      chainHash H root (pre ++ e1 :: suf) ≠ chainHash H root (pre ++ e2 :: suf)

end Autoprize
