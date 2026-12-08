namespace Autoprize

structure StoredKey where
  keyPrefix  : Nat
  secretHash : Nat

def authKey (H : Nat -> Nat) (sk : StoredKey) (candPrefix candSecret : Nat) : Bool :=
  decide (sk.keyPrefix = candPrefix) && decide (H candSecret = sk.secretHash)

def Statement : Prop :=
  ∀ (H : Nat -> Nat),
    (∀ x y, H x = H y -> x = y) ->
    ∀ (sk : StoredKey) (realSecret candPrefix candSecret : Nat),
      sk.secretHash = H realSecret ->
      authKey H sk candPrefix candSecret = true ->
      candPrefix = sk.keyPrefix ∧ candSecret = realSecret

end Autoprize
