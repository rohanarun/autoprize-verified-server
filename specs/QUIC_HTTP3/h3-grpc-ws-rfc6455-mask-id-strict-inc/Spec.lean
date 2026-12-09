namespace Autoprize

def PWsRfc6455Mask5NextId (id : Nat) : Nat := id + 2

def PWsRfc6455Mask5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PWsRfc6455Mask5AllocN n (PWsRfc6455Mask5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PWsRfc6455Mask5AllocN n id = id + 2 * n ∧ PWsRfc6455Mask5AllocN n id % 2 = id % 2

end Autoprize
