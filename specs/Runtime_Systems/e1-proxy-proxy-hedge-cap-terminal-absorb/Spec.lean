namespace Autoprize

def PProxyHedgeCap1Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyHedgeCap1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyHedgeCap1Run n (PProxyHedgeCap1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyHedgeCap1Run n 6 = 6

end Autoprize
