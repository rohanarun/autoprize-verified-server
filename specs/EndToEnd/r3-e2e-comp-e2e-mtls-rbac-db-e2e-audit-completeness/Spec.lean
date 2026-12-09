namespace Autoprize

structure PE2eMtlsRbacDb9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eMtlsRbacDb9Exec (s : PE2eMtlsRbacDb9Sys) (isMut : Bool) : PE2eMtlsRbacDb9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eMtlsRbacDb9ExecAll (s : PE2eMtlsRbacDb9Sys) (reqs : List Bool) : PE2eMtlsRbacDb9Sys :=
  reqs.foldl PE2eMtlsRbacDb9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eMtlsRbacDb9Sys, s.mutations ≤ s.auditLen →
    (PE2eMtlsRbacDb9ExecAll s reqs).mutations ≤ (PE2eMtlsRbacDb9ExecAll s reqs).auditLen

end Autoprize
