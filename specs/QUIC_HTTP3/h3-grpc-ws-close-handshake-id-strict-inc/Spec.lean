namespace Autoprize

def PWsCloseHandshake5NextId (id : Nat) : Nat := id + 2

def PWsCloseHandshake5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PWsCloseHandshake5AllocN n (PWsCloseHandshake5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PWsCloseHandshake5AllocN n id = id + 2 * n ∧ PWsCloseHandshake5AllocN n id % 2 = id % 2

end Autoprize
