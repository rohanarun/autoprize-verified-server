namespace Autoprize

def chainHash (H : Nat -> Nat -> Nat) : Nat -> List Nat -> Nat
  | acc, [] => acc
  | acc, e :: rest => chainHash H (H acc e) rest

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat),
    (∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 -> a1 = a2 ∧ b1 = b2) ->
    ∀ (root : Nat) (log1 log2 : List Nat),
      log1.length = log2.length ->
      chainHash H root log1 = chainHash H root log2 ->
      log1 = log2

end Autoprize
