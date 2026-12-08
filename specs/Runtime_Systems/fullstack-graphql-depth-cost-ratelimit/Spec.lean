namespace Autoprize

structure GqlQuery where
  depth : Nat
  cost  : Nat

structure GqlState where
  maxDepth   : Nat
  remBudget  : Nat
  spentCost  : Nat
  peakDepth  : Nat

def stepGql (s : GqlState) (q : GqlQuery) : GqlState :=
  if q.depth ≤ s.maxDepth && q.cost ≤ s.remBudget then
    { s with
        remBudget := s.remBudget - q.cost
        spentCost := s.spentCost + q.cost
        peakDepth := Nat.max s.peakDepth q.depth }
  else
    s

def runGql (maxDepth budget : Nat) (qs : List GqlQuery) : GqlState :=
  qs.foldl stepGql
    { maxDepth := maxDepth, remBudget := budget, spentCost := 0, peakDepth := 0 }

def Statement : Prop :=
  ∀ (maxDepth budget : Nat) (qs : List GqlQuery),
    let sf := runGql maxDepth budget qs
    sf.remBudget + sf.spentCost = budget ∧
    sf.spentCost ≤ budget ∧
    sf.peakDepth ≤ maxDepth

end Autoprize
