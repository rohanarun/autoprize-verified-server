namespace Autoprize

def PProxyIdleReap5NextId (id : Nat) : Nat := id + 2

def PProxyIdleReap5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyIdleReap5AllocN n (PProxyIdleReap5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyIdleReap5AllocN n id = id + 2 * n ∧ PProxyIdleReap5AllocN n id % 2 = id % 2

end Autoprize
