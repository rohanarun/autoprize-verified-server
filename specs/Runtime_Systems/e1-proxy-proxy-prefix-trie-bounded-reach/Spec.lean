namespace Autoprize

def PProxyPrefixTrie3Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PProxyPrefixTrie3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyPrefixTrie3Run n (PProxyPrefixTrie3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 16 → PProxyPrefixTrie3Run n s = min (s + n) 16

end Autoprize
