namespace Autoprize

structure PE2eCrashRecFull9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eCrashRecFull9Exec (s : PE2eCrashRecFull9Sys) (isMut : Bool) : PE2eCrashRecFull9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eCrashRecFull9ExecAll (s : PE2eCrashRecFull9Sys) (reqs : List Bool) : PE2eCrashRecFull9Sys :=
  reqs.foldl PE2eCrashRecFull9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eCrashRecFull9Sys, s.mutations ≤ s.auditLen →
    (PE2eCrashRecFull9ExecAll s reqs).mutations ≤ (PE2eCrashRecFull9ExecAll s reqs).auditLen

end Autoprize
