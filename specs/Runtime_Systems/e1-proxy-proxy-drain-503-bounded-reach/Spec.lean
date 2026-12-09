namespace Autoprize

def PProxyDrain5033Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyDrain5033Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyDrain5033Run n (PProxyDrain5033Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PProxyDrain5033Run n s = min (s + n) 6

end Autoprize
