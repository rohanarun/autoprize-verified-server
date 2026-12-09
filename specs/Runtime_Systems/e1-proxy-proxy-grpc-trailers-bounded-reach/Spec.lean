namespace Autoprize

def PProxyGrpcTrailers3Step (st : Nat) : Nat := if st < 8 then st + 1 else 8

def PProxyGrpcTrailers3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyGrpcTrailers3Run n (PProxyGrpcTrailers3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → PProxyGrpcTrailers3Run n s = min (s + n) 8

end Autoprize
