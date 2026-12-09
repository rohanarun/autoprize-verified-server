namespace Autoprize

def PSloErrorBudget6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PSloErrorBudget6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PSloErrorBudget6Drain n n = 0

end Autoprize
