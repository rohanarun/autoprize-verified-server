namespace Autoprize

structure PE2eCbRetryIdemp9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eCbRetryIdemp9Exec (s : PE2eCbRetryIdemp9Sys) (isMut : Bool) : PE2eCbRetryIdemp9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eCbRetryIdemp9ExecAll (s : PE2eCbRetryIdemp9Sys) (reqs : List Bool) : PE2eCbRetryIdemp9Sys :=
  reqs.foldl PE2eCbRetryIdemp9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eCbRetryIdemp9Sys, s.mutations ≤ s.auditLen →
    (PE2eCbRetryIdemp9ExecAll s reqs).mutations ≤ (PE2eCbRetryIdemp9ExecAll s reqs).auditLen

end Autoprize
