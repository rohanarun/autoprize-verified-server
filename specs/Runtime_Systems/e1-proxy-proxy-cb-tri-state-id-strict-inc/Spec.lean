namespace Autoprize

def PProxyCbTriState5NextId (id : Nat) : Nat := id + 2

def PProxyCbTriState5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyCbTriState5AllocN n (PProxyCbTriState5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyCbTriState5AllocN n id = id + 2 * n ∧ PProxyCbTriState5AllocN n id % 2 = id % 2

end Autoprize
