namespace Autoprize

def PProxyRetryBudget1Step (st : Nat) : Nat := if st < 10 then st + 1 else 10

def PProxyRetryBudget1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyRetryBudget1Run n (PProxyRetryBudget1Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyRetryBudget1Run n 10 = 10

end Autoprize
