namespace Autoprize

structure GroupCommitState where
  bufferedLsn : Nat
  flushedLsn : Nat
  ackedLsns : List Nat

inductive GCStep : GroupCommitState → GroupCommitState → Prop
  | appendBuf (s : GroupCommitState) (n : Nat) :
      GCStep s ⟨s.bufferedLsn + n, s.flushedLsn, s.ackedLsns⟩
  | flushDisk (s : GroupCommitState) :
      GCStep s ⟨s.bufferedLsn, s.bufferedLsn, s.ackedLsns⟩
  | ackTxn (s : GroupCommitState) (lsn : Nat) (hDur : lsn ≤ s.flushedLsn) :
      GCStep s ⟨s.bufferedLsn, s.flushedLsn, lsn :: s.ackedLsns⟩

inductive GCReach : GroupCommitState → GroupCommitState → Prop
  | refl (s : GroupCommitState) : GCReach s s
  | step {s1 s2 s3 : GroupCommitState} : GCReach s1 s2 → GCStep s2 s3 → GCReach s1 s3

def Statement : Prop :=
  ∀ s : GroupCommitState,
    GCReach ⟨0, 0, []⟩ s →
    s.flushedLsn ≤ s.bufferedLsn ∧ (∀ l, l ∈ s.ackedLsns → l ≤ s.flushedLsn)

end Autoprize