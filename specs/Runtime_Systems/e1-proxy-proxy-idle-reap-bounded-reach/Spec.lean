namespace Autoprize

def PProxyIdleReap3Step (st : Nat) : Nat := if st < 12 then st + 1 else 12

def PProxyIdleReap3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyIdleReap3Run n (PProxyIdleReap3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 12 → PProxyIdleReap3Run n s = min (s + n) 12

end Autoprize
