namespace Autoprize

structure PZ1ClosureFullXdpHttp29State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullXdpHttp29Step (s : PZ1ClosureFullXdpHttp29State) (isMut : Bool) : PZ1ClosureFullXdpHttp29State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullXdpHttp29Run (s : PZ1ClosureFullXdpHttp29State) (reqs : List Bool) : PZ1ClosureFullXdpHttp29State := reqs.foldl PZ1ClosureFullXdpHttp29Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullXdpHttp29State, s.muts ≤ s.audits →
    (PZ1ClosureFullXdpHttp29Run s reqs).muts ≤ (PZ1ClosureFullXdpHttp29Run s reqs).audits

end Autoprize
