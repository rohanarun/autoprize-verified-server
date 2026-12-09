namespace Autoprize

structure PE2eTracePropFull9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eTracePropFull9Exec (s : PE2eTracePropFull9Sys) (isMut : Bool) : PE2eTracePropFull9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eTracePropFull9ExecAll (s : PE2eTracePropFull9Sys) (reqs : List Bool) : PE2eTracePropFull9Sys :=
  reqs.foldl PE2eTracePropFull9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eTracePropFull9Sys, s.mutations ≤ s.auditLen →
    (PE2eTracePropFull9ExecAll s reqs).mutations ≤ (PE2eTracePropFull9ExecAll s reqs).auditLen

end Autoprize
