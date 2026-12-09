namespace Autoprize

structure PE2eJwtCorsCsrf9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eJwtCorsCsrf9Exec (s : PE2eJwtCorsCsrf9Sys) (isMut : Bool) : PE2eJwtCorsCsrf9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eJwtCorsCsrf9ExecAll (s : PE2eJwtCorsCsrf9Sys) (reqs : List Bool) : PE2eJwtCorsCsrf9Sys :=
  reqs.foldl PE2eJwtCorsCsrf9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eJwtCorsCsrf9Sys, s.mutations ≤ s.auditLen →
    (PE2eJwtCorsCsrf9ExecAll s reqs).mutations ≤ (PE2eJwtCorsCsrf9ExecAll s reqs).auditLen

end Autoprize
