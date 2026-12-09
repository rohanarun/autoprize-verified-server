namespace Autoprize

def PProxyCanarySplit5NextId (id : Nat) : Nat := id + 2

def PProxyCanarySplit5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyCanarySplit5AllocN n (PProxyCanarySplit5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyCanarySplit5AllocN n id = id + 2 * n ∧ PProxyCanarySplit5AllocN n id % 2 = id % 2

end Autoprize
