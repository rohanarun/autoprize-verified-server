namespace Autoprize

structure WeightedState where
  remaining     : Nat
  acceptedCost  : Nat
  acceptedCount : Nat

def stepWeighted (s : WeightedState) (cost : Nat) : WeightedState :=
  if cost ≤ s.remaining then
    { remaining := s.remaining - cost
      acceptedCost := s.acceptedCost + cost
      acceptedCount := s.acceptedCount + 1 }
  else
    s

def runWeighted (budget : Nat) (costs : List Nat) : WeightedState :=
  costs.foldl stepWeighted { remaining := budget, acceptedCost := 0, acceptedCount := 0 }

def Statement : Prop :=
  ∀ (budget : Nat) (costs : List Nat),
    let sf := runWeighted budget costs
    sf.remaining + sf.acceptedCost = budget ∧
    sf.acceptedCost ≤ budget ∧
    sf.acceptedCount ≤ costs.length

end Autoprize
