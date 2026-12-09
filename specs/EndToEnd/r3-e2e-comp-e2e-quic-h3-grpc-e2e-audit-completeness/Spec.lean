namespace Autoprize

structure PE2eQuicH3Grpc9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eQuicH3Grpc9Exec (s : PE2eQuicH3Grpc9Sys) (isMut : Bool) : PE2eQuicH3Grpc9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eQuicH3Grpc9ExecAll (s : PE2eQuicH3Grpc9Sys) (reqs : List Bool) : PE2eQuicH3Grpc9Sys :=
  reqs.foldl PE2eQuicH3Grpc9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eQuicH3Grpc9Sys, s.mutations ≤ s.auditLen →
    (PE2eQuicH3Grpc9ExecAll s reqs).mutations ≤ (PE2eQuicH3Grpc9ExecAll s reqs).auditLen

end Autoprize
