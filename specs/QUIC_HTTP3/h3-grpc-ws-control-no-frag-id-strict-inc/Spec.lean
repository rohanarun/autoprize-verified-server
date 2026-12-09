namespace Autoprize

def PWsControlNoFrag5NextId (id : Nat) : Nat := id + 2

def PWsControlNoFrag5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PWsControlNoFrag5AllocN n (PWsControlNoFrag5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PWsControlNoFrag5AllocN n id = id + 2 * n ∧ PWsControlNoFrag5AllocN n id % 2 = id % 2

end Autoprize
