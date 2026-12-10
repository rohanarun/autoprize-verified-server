namespace Autoprize

structure PZ1ClosureFullCtPqTls9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullCtPqTls9Step (s : PZ1ClosureFullCtPqTls9State) (isMut : Bool) : PZ1ClosureFullCtPqTls9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullCtPqTls9Run (s : PZ1ClosureFullCtPqTls9State) (reqs : List Bool) : PZ1ClosureFullCtPqTls9State := reqs.foldl PZ1ClosureFullCtPqTls9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullCtPqTls9State, s.muts ≤ s.audits →
    (PZ1ClosureFullCtPqTls9Run s reqs).muts ≤ (PZ1ClosureFullCtPqTls9Run s reqs).audits

end Autoprize
