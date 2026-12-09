namespace Autoprize

def PProxyCanarySplit3Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyCanarySplit3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyCanarySplit3Run n (PProxyCanarySplit3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → PProxyCanarySplit3Run n s = min (s + n) 10

end Autoprize
