namespace Autoprize

def PProxyBodyLimit3Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PProxyBodyLimit3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyBodyLimit3Run n (PProxyBodyLimit3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 16 → PProxyBodyLimit3Run n s = min (s + n) 16

end Autoprize
