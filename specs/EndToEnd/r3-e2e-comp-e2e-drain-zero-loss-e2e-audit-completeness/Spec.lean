namespace Autoprize

structure PE2eDrainZeroLoss9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eDrainZeroLoss9Exec (s : PE2eDrainZeroLoss9Sys) (isMut : Bool) : PE2eDrainZeroLoss9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eDrainZeroLoss9ExecAll (s : PE2eDrainZeroLoss9Sys) (reqs : List Bool) : PE2eDrainZeroLoss9Sys :=
  reqs.foldl PE2eDrainZeroLoss9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eDrainZeroLoss9Sys, s.mutations ≤ s.auditLen →
    (PE2eDrainZeroLoss9ExecAll s reqs).mutations ≤ (PE2eDrainZeroLoss9ExecAll s reqs).auditLen

end Autoprize
