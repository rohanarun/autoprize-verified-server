namespace Autoprize

structure PZ1ClosureFullQuicH3Db9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullQuicH3Db9Step (s : PZ1ClosureFullQuicH3Db9State) (isMut : Bool) : PZ1ClosureFullQuicH3Db9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullQuicH3Db9Run (s : PZ1ClosureFullQuicH3Db9State) (reqs : List Bool) : PZ1ClosureFullQuicH3Db9State := reqs.foldl PZ1ClosureFullQuicH3Db9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullQuicH3Db9State, s.muts ≤ s.audits →
    (PZ1ClosureFullQuicH3Db9Run s reqs).muts ≤ (PZ1ClosureFullQuicH3Db9Run s reqs).audits

end Autoprize
