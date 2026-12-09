namespace Autoprize

def PH3GoawayIdDec5NextId (id : Nat) : Nat := id + 2

def PH3GoawayIdDec5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PH3GoawayIdDec5AllocN n (PH3GoawayIdDec5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PH3GoawayIdDec5AllocN n id = id + 2 * n ∧ PH3GoawayIdDec5AllocN n id % 2 = id % 2

end Autoprize
