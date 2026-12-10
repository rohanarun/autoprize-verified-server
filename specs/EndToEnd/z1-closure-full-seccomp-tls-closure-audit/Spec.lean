namespace Autoprize

structure PZ1ClosureFullSeccompTls9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullSeccompTls9Step (s : PZ1ClosureFullSeccompTls9State) (isMut : Bool) : PZ1ClosureFullSeccompTls9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullSeccompTls9Run (s : PZ1ClosureFullSeccompTls9State) (reqs : List Bool) : PZ1ClosureFullSeccompTls9State := reqs.foldl PZ1ClosureFullSeccompTls9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullSeccompTls9State, s.muts ≤ s.audits →
    (PZ1ClosureFullSeccompTls9Run s reqs).muts ≤ (PZ1ClosureFullSeccompTls9Run s reqs).audits

end Autoprize
