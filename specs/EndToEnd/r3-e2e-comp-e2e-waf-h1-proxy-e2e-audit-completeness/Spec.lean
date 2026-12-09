namespace Autoprize

structure PE2eWafH1Proxy9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eWafH1Proxy9Exec (s : PE2eWafH1Proxy9Sys) (isMut : Bool) : PE2eWafH1Proxy9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eWafH1Proxy9ExecAll (s : PE2eWafH1Proxy9Sys) (reqs : List Bool) : PE2eWafH1Proxy9Sys :=
  reqs.foldl PE2eWafH1Proxy9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eWafH1Proxy9Sys, s.mutations ≤ s.auditLen →
    (PE2eWafH1Proxy9ExecAll s reqs).mutations ≤ (PE2eWafH1Proxy9ExecAll s reqs).auditLen

end Autoprize
