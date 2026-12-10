namespace Autoprize

structure PZ1ClosureFullPkiMtls9State where
  muts : Nat
  audits : Nat

def PZ1ClosureFullPkiMtls9Step (s : PZ1ClosureFullPkiMtls9State) (isMut : Bool) : PZ1ClosureFullPkiMtls9State :=
  if isMut then { muts := s.muts + 1, audits := s.audits + 1 } else s

def PZ1ClosureFullPkiMtls9Run (s : PZ1ClosureFullPkiMtls9State) (reqs : List Bool) : PZ1ClosureFullPkiMtls9State := reqs.foldl PZ1ClosureFullPkiMtls9Step s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PZ1ClosureFullPkiMtls9State, s.muts ≤ s.audits →
    (PZ1ClosureFullPkiMtls9Run s reqs).muts ≤ (PZ1ClosureFullPkiMtls9Run s reqs).audits

end Autoprize
