namespace Autoprize

def PProxyGrpcTrailers1Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyGrpcTrailers1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyGrpcTrailers1Run n (PProxyGrpcTrailers1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyGrpcTrailers1Run n 8 = 8

end Autoprize
