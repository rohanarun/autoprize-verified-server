namespace Autoprize

def chainDigest (H : Nat -> Nat -> Nat) (seed : Nat) : List Nat -> Nat
  | [] => seed
  | e :: es => chainDigest H (H seed e) es

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat),
    (∀ h1 e1 h2 e2, H h1 e1 = H h2 e2 -> h1 = h2 ∧ e1 = e2) ->
    ∀ (seed : Nat) (log1 log2 : List Nat),
      log1.length = log2.length ->
      chainDigest H seed log1 = chainDigest H seed log2 ->
      log1 = log2

end Autoprize
