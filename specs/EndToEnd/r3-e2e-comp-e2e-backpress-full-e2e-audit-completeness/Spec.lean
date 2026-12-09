namespace Autoprize

structure PE2eBackpressFull9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eBackpressFull9Exec (s : PE2eBackpressFull9Sys) (isMut : Bool) : PE2eBackpressFull9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eBackpressFull9ExecAll (s : PE2eBackpressFull9Sys) (reqs : List Bool) : PE2eBackpressFull9Sys :=
  reqs.foldl PE2eBackpressFull9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eBackpressFull9Sys, s.mutations ≤ s.auditLen →
    (PE2eBackpressFull9ExecAll s reqs).mutations ≤ (PE2eBackpressFull9ExecAll s reqs).auditLen

end Autoprize
