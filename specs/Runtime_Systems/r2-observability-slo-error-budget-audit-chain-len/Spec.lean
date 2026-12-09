namespace Autoprize

def PSloErrorBudget9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PSloErrorBudget9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PSloErrorBudget9AppendN k len = len + k

end Autoprize
