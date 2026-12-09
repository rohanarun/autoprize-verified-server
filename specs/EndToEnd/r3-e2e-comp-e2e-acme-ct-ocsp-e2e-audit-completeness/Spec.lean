namespace Autoprize

structure PE2eAcmeCtOcsp9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eAcmeCtOcsp9Exec (s : PE2eAcmeCtOcsp9Sys) (isMut : Bool) : PE2eAcmeCtOcsp9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eAcmeCtOcsp9ExecAll (s : PE2eAcmeCtOcsp9Sys) (reqs : List Bool) : PE2eAcmeCtOcsp9Sys :=
  reqs.foldl PE2eAcmeCtOcsp9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eAcmeCtOcsp9Sys, s.mutations ≤ s.auditLen →
    (PE2eAcmeCtOcsp9ExecAll s reqs).mutations ≤ (PE2eAcmeCtOcsp9ExecAll s reqs).auditLen

end Autoprize
