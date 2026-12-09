namespace Autoprize

def PProxyCbProbeCap3Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyCbProbeCap3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyCbProbeCap3Run n (PProxyCbProbeCap3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → PProxyCbProbeCap3Run n s = min (s + n) 6

end Autoprize
