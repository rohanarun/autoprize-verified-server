namespace Autoprize

structure PZ1ClosureFullHaDrain9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullHaDrain9Step (s : PZ1ClosureFullHaDrain9State) (isMut : Bool) : PZ1ClosureFullHaDrain9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullHaDrain9Run (s : PZ1ClosureFullHaDrain9State) (reqs : List Bool) : PZ1ClosureFullHaDrain9State := reqs.foldl PZ1ClosureFullHaDrain9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullHaDrain9State, s.muts ≤ s.audits →
    (PZ1ClosureFullHaDrain9Run s reqs).muts ≤ (PZ1ClosureFullHaDrain9Run s reqs).audits

end Autoprize
