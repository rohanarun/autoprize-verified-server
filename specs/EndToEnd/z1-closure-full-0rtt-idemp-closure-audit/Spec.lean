namespace Autoprize

structure PZ1ClosureFull0rttIdemp9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFull0rttIdemp9Step (s : PZ1ClosureFull0rttIdemp9State) (isMut : Bool) : PZ1ClosureFull0rttIdemp9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFull0rttIdemp9Run (s : PZ1ClosureFull0rttIdemp9State) (reqs : List Bool) : PZ1ClosureFull0rttIdemp9State := reqs.foldl PZ1ClosureFull0rttIdemp9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFull0rttIdemp9State, s.muts ≤ s.audits →
    (PZ1ClosureFull0rttIdemp9Run s reqs).muts ≤ (PZ1ClosureFull0rttIdemp9Run s reqs).audits

end Autoprize
