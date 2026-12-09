namespace Autoprize

structure PE2eTenantIsoFull9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eTenantIsoFull9Exec (s : PE2eTenantIsoFull9Sys) (isMut : Bool) : PE2eTenantIsoFull9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eTenantIsoFull9ExecAll (s : PE2eTenantIsoFull9Sys) (reqs : List Bool) : PE2eTenantIsoFull9Sys :=
  reqs.foldl PE2eTenantIsoFull9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eTenantIsoFull9Sys, s.mutations ≤ s.auditLen →
    (PE2eTenantIsoFull9ExecAll s reqs).mutations ≤ (PE2eTenantIsoFull9ExecAll s reqs).auditLen

end Autoprize
