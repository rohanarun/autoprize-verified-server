namespace Autoprize

def PProxyRespHdrSan5NextId (id : Nat) : Nat := id + 2

def PProxyRespHdrSan5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyRespHdrSan5AllocN n (PProxyRespHdrSan5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyRespHdrSan5AllocN n id = id + 2 * n ∧ PProxyRespHdrSan5AllocN n id % 2 = id % 2

end Autoprize
