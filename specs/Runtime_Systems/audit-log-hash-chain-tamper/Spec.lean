namespace Autoprize

def chainHash (H : Nat -> Nat -> Nat) (seed : Nat) : List Nat -> Nat
  | [] => seed
  | e :: rest => H (chainHash H seed rest) e

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat) (seed : Nat),
    (∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 -> a1 = a2 ∧ b1 = b2) ->
    (∀ a b, H a b ≠ seed) ->
    ∀ (l1 l2 : List Nat),
      chainHash H seed l1 = chainHash H seed l2 -> l1 = l2

end Autoprize
