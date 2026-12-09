namespace Autoprize

structure PE2eRekeyZeroDown9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eRekeyZeroDown9Exec (s : PE2eRekeyZeroDown9Sys) (isMut : Bool) : PE2eRekeyZeroDown9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eRekeyZeroDown9ExecAll (s : PE2eRekeyZeroDown9Sys) (reqs : List Bool) : PE2eRekeyZeroDown9Sys :=
  reqs.foldl PE2eRekeyZeroDown9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eRekeyZeroDown9Sys, s.mutations ≤ s.auditLen →
    (PE2eRekeyZeroDown9ExecAll s reqs).mutations ≤ (PE2eRekeyZeroDown9ExecAll s reqs).auditLen

end Autoprize
