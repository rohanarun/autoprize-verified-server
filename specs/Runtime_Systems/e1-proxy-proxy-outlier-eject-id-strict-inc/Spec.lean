namespace Autoprize

def PProxyOutlierEject5NextId (id : Nat) : Nat := id + 2

def PProxyOutlierEject5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyOutlierEject5AllocN n (PProxyOutlierEject5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyOutlierEject5AllocN n id = id + 2 * n ∧ PProxyOutlierEject5AllocN n id % 2 = id % 2

end Autoprize
