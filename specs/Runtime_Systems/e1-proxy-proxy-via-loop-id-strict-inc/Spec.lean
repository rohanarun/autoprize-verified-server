namespace Autoprize

def PProxyViaLoop5NextId (id : Nat) : Nat := id + 2

def PProxyViaLoop5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyViaLoop5AllocN n (PProxyViaLoop5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyViaLoop5AllocN n id = id + 2 * n ∧ PProxyViaLoop5AllocN n id % 2 = id % 2

end Autoprize
