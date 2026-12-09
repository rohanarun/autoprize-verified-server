namespace Autoprize

def PProxyXffTrust5NextId (id : Nat) : Nat := id + 2

def PProxyXffTrust5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyXffTrust5AllocN n (PProxyXffTrust5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyXffTrust5AllocN n id = id + 2 * n ∧ PProxyXffTrust5AllocN n id % 2 = id % 2

end Autoprize
