namespace Autoprize

structure PE2eDnsDaneTls9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eDnsDaneTls9Exec (s : PE2eDnsDaneTls9Sys) (isMut : Bool) : PE2eDnsDaneTls9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eDnsDaneTls9ExecAll (s : PE2eDnsDaneTls9Sys) (reqs : List Bool) : PE2eDnsDaneTls9Sys :=
  reqs.foldl PE2eDnsDaneTls9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eDnsDaneTls9Sys, s.mutations ≤ s.auditLen →
    (PE2eDnsDaneTls9ExecAll s reqs).mutations ≤ (PE2eDnsDaneTls9ExecAll s reqs).auditLen

end Autoprize
