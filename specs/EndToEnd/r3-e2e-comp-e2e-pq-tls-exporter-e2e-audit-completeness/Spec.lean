namespace Autoprize

structure PE2ePqTlsExporter9Sys where
  mutations : Nat
  auditLen : Nat

def PE2ePqTlsExporter9Exec (s : PE2ePqTlsExporter9Sys) (isMut : Bool) : PE2ePqTlsExporter9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2ePqTlsExporter9ExecAll (s : PE2ePqTlsExporter9Sys) (reqs : List Bool) : PE2ePqTlsExporter9Sys :=
  reqs.foldl PE2ePqTlsExporter9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2ePqTlsExporter9Sys, s.mutations ≤ s.auditLen →
    (PE2ePqTlsExporter9ExecAll s reqs).mutations ≤ (PE2ePqTlsExporter9ExecAll s reqs).auditLen

end Autoprize
