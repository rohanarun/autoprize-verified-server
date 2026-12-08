namespace Autoprize

inductive RaftRole where
  | follower
  | candidate
  | leader
  deriving DecidableEq

structure RaftNode where
  currentTerm : Nat
  role : RaftRole
  votedFor : Option Nat

inductive RaftStep : RaftNode → RaftNode → Prop
  | startElection (s : RaftNode) (selfId : Nat) :
      RaftStep s ⟨s.currentTerm + 1, RaftRole.candidate, some selfId⟩
  | discoverHigherTerm (s : RaftNode) (t : Nat) (h : s.currentTerm < t) :
      RaftStep s ⟨t, RaftRole.follower, none⟩
  | grantVote (s : RaftNode) (cand : Nat) (h : s.votedFor = none) :
      RaftStep s ⟨s.currentTerm, RaftRole.follower, some cand⟩
  | winElection (s : RaftNode) (h : s.role = RaftRole.candidate) :
      RaftStep s ⟨s.currentTerm, RaftRole.leader, s.votedFor⟩

inductive RaftReach : RaftNode → RaftNode → Prop
  | refl (s : RaftNode) : RaftReach s s
  | step {s1 s2 s3 : RaftNode} : RaftReach s1 s2 → RaftStep s2 s3 → RaftReach s1 s3

def Statement : Prop :=
  ∀ s1 s2 : RaftNode,
    RaftReach s1 s2 →
    s1.currentTerm ≤ s2.currentTerm

end Autoprize