namespace Autoprize

def PProxyHedgeCap3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyHedgeCap3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyHedgeCap3Run n (PProxyHedgeCap3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PProxyHedgeCap3Run n s = min (s + n) 6

end Autoprize
