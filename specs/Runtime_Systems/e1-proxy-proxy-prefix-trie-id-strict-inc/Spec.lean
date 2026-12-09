namespace Autoprize

def PProxyPrefixTrie5NextId (id : Nat) : Nat := id + 2

def PProxyPrefixTrie5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyPrefixTrie5AllocN n (PProxyPrefixTrie5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyPrefixTrie5AllocN n id = id + 2 * n ∧ PProxyPrefixTrie5AllocN n id % 2 = id % 2

end Autoprize
