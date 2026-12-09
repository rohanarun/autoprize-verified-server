namespace Autoprize

structure PE2e0rttIdempGet9Sys where
  mutations : Nat
  auditLen : Nat

def PE2e0rttIdempGet9Exec (s : PE2e0rttIdempGet9Sys) (isMut : Bool) : PE2e0rttIdempGet9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2e0rttIdempGet9ExecAll (s : PE2e0rttIdempGet9Sys) (reqs : List Bool) : PE2e0rttIdempGet9Sys :=
  reqs.foldl PE2e0rttIdempGet9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2e0rttIdempGet9Sys, s.mutations ≤ s.auditLen →
    (PE2e0rttIdempGet9ExecAll s reqs).mutations ≤ (PE2e0rttIdempGet9ExecAll s reqs).auditLen

end Autoprize
