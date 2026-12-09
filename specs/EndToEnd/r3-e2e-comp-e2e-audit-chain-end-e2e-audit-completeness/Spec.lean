namespace Autoprize

structure PE2eAuditChainEnd9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eAuditChainEnd9Exec (s : PE2eAuditChainEnd9Sys) (isMut : Bool) : PE2eAuditChainEnd9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eAuditChainEnd9ExecAll (s : PE2eAuditChainEnd9Sys) (reqs : List Bool) : PE2eAuditChainEnd9Sys :=
  reqs.foldl PE2eAuditChainEnd9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eAuditChainEnd9Sys, s.mutations ≤ s.auditLen →
    (PE2eAuditChainEnd9ExecAll s reqs).mutations ≤ (PE2eAuditChainEnd9ExecAll s reqs).auditLen

end Autoprize
