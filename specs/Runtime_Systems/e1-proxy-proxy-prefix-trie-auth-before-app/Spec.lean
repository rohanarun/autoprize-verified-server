namespace Autoprize

def PProxyPrefixTrie2CanSendApp (phase : Nat) : Bool := decide (3 ≤ phase)

def Statement : Prop :=
  ∀ ph : Nat, ph < 3 → PProxyPrefixTrie2CanSendApp ph = false

end Autoprize
