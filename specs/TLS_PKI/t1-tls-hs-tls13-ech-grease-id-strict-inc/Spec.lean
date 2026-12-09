namespace Autoprize

def PTls13EchGrease5NextId (id : Nat) : Nat := id + 2

def PTls13EchGrease5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls13EchGrease5AllocN n (PTls13EchGrease5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls13EchGrease5AllocN n id = id + 2 * n ∧ PTls13EchGrease5AllocN n id % 2 = id % 2

end Autoprize
