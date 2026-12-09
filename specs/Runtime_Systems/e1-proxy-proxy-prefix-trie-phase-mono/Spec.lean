namespace Autoprize

def PProxyPrefixTrie0Step (st : Nat) : Nat := if st < 16 then st + 1 else st

def Statement : Prop :=
  ∀ st : Nat, st ≤ PProxyPrefixTrie0Step st ∧ (st ≤ 16 → PProxyPrefixTrie0Step st ≤ 16)

end Autoprize
