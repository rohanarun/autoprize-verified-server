namespace Autoprize

def PWsFragContinuation5NextId (id : Nat) : Nat := id + 2

def PWsFragContinuation5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PWsFragContinuation5AllocN n (PWsFragContinuation5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PWsFragContinuation5AllocN n id = id + 2 * n ∧ PWsFragContinuation5AllocN n id % 2 = id % 2

end Autoprize
