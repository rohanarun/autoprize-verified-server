namespace Autoprize

def PTls13MiddleboxCcs5NextId (id : Nat) : Nat := id + 2

def PTls13MiddleboxCcs5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13MiddleboxCcs5AllocN n (PTls13MiddleboxCcs5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13MiddleboxCcs5AllocN n id = id + 2 * n ∧ PTls13MiddleboxCcs5AllocN n id % 2 = id % 2

end Autoprize
