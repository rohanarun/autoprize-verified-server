namespace Autoprize

def PProxyGrpcTrailers5NextId (id : Nat) : Nat := id + 2

def PProxyGrpcTrailers5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyGrpcTrailers5AllocN n (PProxyGrpcTrailers5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyGrpcTrailers5AllocN n id = id + 2 * n ∧ PProxyGrpcTrailers5AllocN n id % 2 = id % 2

end Autoprize
