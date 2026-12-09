namespace Autoprize

def PHealthLiveBudget9AppendN : Nat → Nat → Nat
  | 0, len => len
  | k + 1, len => PHealthLiveBudget9AppendN k (len + 1)

def Statement : Prop :=
  ∀ k len : Nat, PHealthLiveBudget9AppendN k len = len + k

end Autoprize
