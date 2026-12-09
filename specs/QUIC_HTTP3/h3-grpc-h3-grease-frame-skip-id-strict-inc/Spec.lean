namespace Autoprize

def PH3GreaseFrameSkip5NextId (id : Nat) : Nat := id + 2

def PH3GreaseFrameSkip5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PH3GreaseFrameSkip5AllocN n (PH3GreaseFrameSkip5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PH3GreaseFrameSkip5AllocN n id = id + 2 * n ∧ PH3GreaseFrameSkip5AllocN n id % 2 = id % 2

end Autoprize
