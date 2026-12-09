namespace Autoprize

def PHealthLiveBudget6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PHealthLiveBudget6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PHealthLiveBudget6Drain n n = 0

end Autoprize
