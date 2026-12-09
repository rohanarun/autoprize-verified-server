namespace Autoprize

def PProxyBodyLimit5NextId (id : Nat) : Nat := id + 2

def PProxyBodyLimit5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyBodyLimit5AllocN n (PProxyBodyLimit5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyBodyLimit5AllocN n id = id + 2 * n ∧ PProxyBodyLimit5AllocN n id % 2 = id % 2

end Autoprize
