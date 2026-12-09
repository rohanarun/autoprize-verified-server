namespace Autoprize

def PProxyCbProbeCap5NextId (id : Nat) : Nat := id + 2

def PProxyCbProbeCap5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyCbProbeCap5AllocN n (PProxyCbProbeCap5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyCbProbeCap5AllocN n id = id + 2 * n ∧ PProxyCbProbeCap5AllocN n id % 2 = id % 2

end Autoprize
