namespace Autoprize

def PProxyRetryBudget3Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyRetryBudget3Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyRetryBudget3Run n (PProxyRetryBudget3Step s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → PProxyRetryBudget3Run n s = min (s + n) 10

end Autoprize
