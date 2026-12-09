namespace Autoprize

structure PE2eIngressTlsH29Sys where
  mutations : Nat
  auditLen : Nat

def PE2eIngressTlsH29Exec (s : PE2eIngressTlsH29Sys) (isMut : Bool) : PE2eIngressTlsH29Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eIngressTlsH29ExecAll (s : PE2eIngressTlsH29Sys) (reqs : List Bool) : PE2eIngressTlsH29Sys :=
  reqs.foldl PE2eIngressTlsH29Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eIngressTlsH29Sys, s.mutations ≤ s.auditLen →
    (PE2eIngressTlsH29ExecAll s reqs).mutations ≤ (PE2eIngressTlsH29ExecAll s reqs).auditLen

end Autoprize
