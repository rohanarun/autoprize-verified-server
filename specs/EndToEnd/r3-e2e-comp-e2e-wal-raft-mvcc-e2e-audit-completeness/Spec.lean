namespace Autoprize

structure PE2eWalRaftMvcc9Sys where
  mutations : Nat
  auditLen : Nat

def PE2eWalRaftMvcc9Exec (s : PE2eWalRaftMvcc9Sys) (isMut : Bool) : PE2eWalRaftMvcc9Sys :=
  if isMut then { mutations := s.mutations + 1, auditLen := s.auditLen + 1 } else s

def PE2eWalRaftMvcc9ExecAll (s : PE2eWalRaftMvcc9Sys) (reqs : List Bool) : PE2eWalRaftMvcc9Sys :=
  reqs.foldl PE2eWalRaftMvcc9Exec s

def Statement : Prop :=
  ∀ reqs : List Bool, ∀ s : PE2eWalRaftMvcc9Sys, s.mutations ≤ s.auditLen →
    (PE2eWalRaftMvcc9ExecAll s reqs).mutations ≤ (PE2eWalRaftMvcc9ExecAll s reqs).auditLen

end Autoprize
