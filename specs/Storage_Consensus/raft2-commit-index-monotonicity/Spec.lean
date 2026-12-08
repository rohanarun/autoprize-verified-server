namespace Autoprize

structure LeaderState where
  logLen : Nat
  commitIndex : Nat

inductive LeaderStep : LeaderState → LeaderState → Prop
  | appendEntry (s : LeaderState) :
      LeaderStep s ⟨s.logLen + 1, s.commitIndex⟩
  | advanceCommit (s : LeaderState) (newCommit : Nat)
      (hMono : s.commitIndex ≤ newCommit)
      (hBound : newCommit ≤ s.logLen) :
      LeaderStep s ⟨s.logLen, newCommit⟩

inductive LeaderReach : LeaderState → LeaderState → Prop
  | refl (s : LeaderState) : LeaderReach s s
  | step {s1 s2 s3 : LeaderState} : LeaderReach s1 s2 → LeaderStep s2 s3 → LeaderReach s1 s3

def Statement : Prop :=
  ∀ s0 s : LeaderState,
    s0.commitIndex ≤ s0.logLen →
    LeaderReach s0 s →
    s.commitIndex ≤ s.logLen ∧ s0.commitIndex ≤ s.commitIndex

end Autoprize