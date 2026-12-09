namespace Autoprize

structure PE2eLsmCacheSf9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eLsmCacheSf9Exec (s : PE2eLsmCacheSf9Sys) (isMut : Bool) : PE2eLsmCacheSf9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eLsmCacheSf9ExecAll (s : PE2eLsmCacheSf9Sys) (reqs : List Bool) : PE2eLsmCacheSf9Sys :=
  reqs.foldl PE2eLsmCacheSf9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eLsmCacheSf9Sys, s.mutations ≤ s.auditLen →
    (PE2eLsmCacheSf9ExecAll s reqs).mutations ≤ (PE2eLsmCacheSf9ExecAll s reqs).auditLen

end Autoprize
