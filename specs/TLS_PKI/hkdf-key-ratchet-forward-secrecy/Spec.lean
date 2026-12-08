namespace Autoprize

def ratchetKey (kdf : Nat -> Nat -> Nat) (initKey : Nat) : Nat -> Nat
  | 0 => initKey
  | n + 1 => kdf (n + 1) (ratchetKey kdf initKey n)

def Statement : Prop :=
  ∀ (kdf : Nat -> Nat -> Nat) (initKey : Nat),
    (∀ e1 k1 e2 k2, kdf e1 k1 = kdf e2 k2 -> e1 = e2 ∧ k1 = k2) ->
    (∀ e k, e ≥ 1 -> kdf e k ≠ initKey) ->
    ∀ i j : Nat, ratchetKey kdf initKey i = ratchetKey kdf initKey j -> i = j

end Autoprize
