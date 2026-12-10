namespace Autoprize

structure PZ1ClosureFullVmmAsync9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullVmmAsync9Step (s : PZ1ClosureFullVmmAsync9State) (isMut : Bool) : PZ1ClosureFullVmmAsync9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullVmmAsync9Run (s : PZ1ClosureFullVmmAsync9State) (reqs : List Bool) : PZ1ClosureFullVmmAsync9State := reqs.foldl PZ1ClosureFullVmmAsync9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullVmmAsync9State, s.muts ≤ s.audits →
    (PZ1ClosureFullVmmAsync9Run s reqs).muts ≤ (PZ1ClosureFullVmmAsync9Run s reqs).audits

end Autoprize
