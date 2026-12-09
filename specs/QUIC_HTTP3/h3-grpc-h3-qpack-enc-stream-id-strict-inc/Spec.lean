namespace Autoprize

def PH3QpackEncStream5NextId (id : Nat) : Nat := id + 2

def PH3QpackEncStream5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PH3QpackEncStream5AllocN n (PH3QpackEncStream5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PH3QpackEncStream5AllocN n id = id + 2 * n ∧ PH3QpackEncStream5AllocN n id % 2 = id % 2

end Autoprize
