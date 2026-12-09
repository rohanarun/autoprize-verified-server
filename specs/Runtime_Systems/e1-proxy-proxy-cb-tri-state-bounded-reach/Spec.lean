namespace Autoprize

def PProxyCbTriState3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyCbTriState3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyCbTriState3Run n (PProxyCbTriState3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PProxyCbTriState3Run n s = min (s + n) 6

end Autoprize
