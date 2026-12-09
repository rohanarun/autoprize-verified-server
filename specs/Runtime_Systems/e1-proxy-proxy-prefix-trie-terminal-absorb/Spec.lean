namespace Autoprize

def PProxyPrefixTrie1Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PProxyPrefixTrie1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyPrefixTrie1Run n (PProxyPrefixTrie1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyPrefixTrie1Run n 16 = 16

end Autoprize
