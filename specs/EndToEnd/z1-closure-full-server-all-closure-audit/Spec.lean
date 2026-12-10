namespace Autoprize

structure PZ1ClosureFullServerAll9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullServerAll9Step (s : PZ1ClosureFullServerAll9State) (isMut : Bool) : PZ1ClosureFullServerAll9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullServerAll9Run (s : PZ1ClosureFullServerAll9State) (reqs : List Bool) : PZ1ClosureFullServerAll9State := reqs.foldl PZ1ClosureFullServerAll9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullServerAll9State, s.muts ≤ s.audits →
    (PZ1ClosureFullServerAll9Run s reqs).muts ≤ (PZ1ClosureFullServerAll9Run s reqs).audits

end Autoprize
