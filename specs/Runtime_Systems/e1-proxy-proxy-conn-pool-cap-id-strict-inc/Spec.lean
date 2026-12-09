namespace Autoprize

def PProxyConnPoolCap5NextId (id : Nat) : Nat := id + 2

def PProxyConnPoolCap5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyConnPoolCap5AllocN n (PProxyConnPoolCap5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyConnPoolCap5AllocN n id = id + 2 * n ∧ PProxyConnPoolCap5AllocN n id % 2 = id % 2

end Autoprize
