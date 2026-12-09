namespace Autoprize

def PProxyPrefixTrie8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyPrefixTrie8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyPrefixTrie8ChildBudget parent elapsed cap ≤ cap

end Autoprize
