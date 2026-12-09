namespace Autoprize

def PProxyHedgeCap5NextId (id : Nat) : Nat := id + 2

def PProxyHedgeCap5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyHedgeCap5AllocN n (PProxyHedgeCap5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyHedgeCap5AllocN n id = id + 2 * n ∧ PProxyHedgeCap5AllocN n id % 2 = id % 2

end Autoprize
