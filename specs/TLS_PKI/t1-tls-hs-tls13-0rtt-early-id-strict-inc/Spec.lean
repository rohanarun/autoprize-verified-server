namespace Autoprize

def PTls130rttEarly5NextId (id : Nat) : Nat := id + 2

def PTls130rttEarly5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PTls130rttEarly5AllocN n (PTls130rttEarly5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PTls130rttEarly5AllocN n id = id + 2 * n ∧ PTls130rttEarly5AllocN n id % 2 = id % 2

end Autoprize
