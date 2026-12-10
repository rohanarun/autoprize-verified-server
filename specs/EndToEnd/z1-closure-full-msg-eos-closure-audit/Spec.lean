namespace Autoprize

structure PZ1ClosureFullMsgEos9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullMsgEos9Step (s : PZ1ClosureFullMsgEos9State) (isMut : Bool) : PZ1ClosureFullMsgEos9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullMsgEos9Run (s : PZ1ClosureFullMsgEos9State) (reqs : List Bool) : PZ1ClosureFullMsgEos9State := reqs.foldl PZ1ClosureFullMsgEos9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullMsgEos9State, s.muts ≤ s.audits →
    (PZ1ClosureFullMsgEos9Run s reqs).muts ≤ (PZ1ClosureFullMsgEos9Run s reqs).audits

end Autoprize
