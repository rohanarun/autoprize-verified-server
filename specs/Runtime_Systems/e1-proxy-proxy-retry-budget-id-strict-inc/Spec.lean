namespace Autoprize

def PProxyRetryBudget5NextId (id : Nat) : Nat := id + 2

def PProxyRetryBudget5AllocN : Nat → Nat → Nat
  | 0, id => id
  | n + 1, id => PProxyRetryBudget5AllocN n (PProxyRetryBudget5NextId id)

def Statement : Prop :=
  ∀ n id : Nat, PProxyRetryBudget5AllocN n id = id + 2 * n ∧ PProxyRetryBudget5AllocN n id % 2 = id % 2

end Autoprize
