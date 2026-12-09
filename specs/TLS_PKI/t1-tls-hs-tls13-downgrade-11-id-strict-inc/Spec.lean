namespace Autoprize

def PTls13Downgrade115NextId (id : Nat) : Nat := id + 2

def PTls13Downgrade115AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13Downgrade115AllocN n (PTls13Downgrade115NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13Downgrade115AllocN n id = id + 2 * n ∧ PTls13Downgrade115AllocN n id % 2 = id % 2

end Autoprize
