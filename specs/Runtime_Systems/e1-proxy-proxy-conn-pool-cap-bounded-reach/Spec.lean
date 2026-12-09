namespace Autoprize

def PProxyConnPoolCap3Step (st : Nat) : Nat := if st < 16 then st + 1 else 16

def PProxyConnPoolCap3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyConnPoolCap3Run n (PProxyConnPoolCap3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 16 → PProxyConnPoolCap3Run n s = min (s + n) 16

end Autoprize
