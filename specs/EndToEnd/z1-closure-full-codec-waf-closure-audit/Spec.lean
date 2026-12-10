namespace Autoprize

structure PZ1ClosureFullCodecWaf9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullCodecWaf9Step (s : PZ1ClosureFullCodecWaf9State) (isMut : Bool) : PZ1ClosureFullCodecWaf9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullCodecWaf9Run (s : PZ1ClosureFullCodecWaf9State) (reqs : List Bool) : PZ1ClosureFullCodecWaf9State := reqs.foldl PZ1ClosureFullCodecWaf9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullCodecWaf9State, s.muts ≤ s.audits →
    (PZ1ClosureFullCodecWaf9Run s reqs).muts ≤ (PZ1ClosureFullCodecWaf9Run s reqs).audits

end Autoprize
