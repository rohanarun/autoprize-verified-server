namespace Autoprize

def PH3QpackRicBound5NextId (id : Nat) : Nat := id + 2

def PH3QpackRicBound5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PH3QpackRicBound5AllocN n (PH3QpackRicBound5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PH3QpackRicBound5AllocN n id = id + 2 * n ∧ PH3QpackRicBound5AllocN n id % 2 = id % 2

end Autoprize
