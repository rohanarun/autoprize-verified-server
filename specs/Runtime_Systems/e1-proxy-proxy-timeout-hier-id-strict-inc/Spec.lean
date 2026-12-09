namespace Autoprize

def PProxyTimeoutHier5NextId (id : Nat) : Nat := id + 2

def PProxyTimeoutHier5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyTimeoutHier5AllocN n (PProxyTimeoutHier5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyTimeoutHier5AllocN n id = id + 2 * n ∧ PProxyTimeoutHier5AllocN n id % 2 = id % 2

end Autoprize
