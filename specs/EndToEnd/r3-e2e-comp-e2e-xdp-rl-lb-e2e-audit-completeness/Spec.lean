namespace Autoprize

structure PE2eXdpRlLb9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eXdpRlLb9Exec (s : PE2eXdpRlLb9Sys) (isMut : Bool) : PE2eXdpRlLb9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eXdpRlLb9ExecAll (s : PE2eXdpRlLb9Sys) (reqs : List Bool) : PE2eXdpRlLb9Sys :=
  reqs.foldl PE2eXdpRlLb9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eXdpRlLb9Sys, s.mutations ≤ s.auditLen →
    (PE2eXdpRlLb9ExecAll s reqs).mutations ≤ (PE2eXdpRlLb9ExecAll s reqs).auditLen

end Autoprize
