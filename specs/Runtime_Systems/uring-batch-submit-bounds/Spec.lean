namespace Autoprize

structure BatchUring where
  maxInFlight : Nat
  sqReady : Nat
  inFlight : Nat
  completed : Nat
  totalEnqueued : Nat

inductive BatchUringStep : BatchUring → BatchUring → Prop
  | stage (s : BatchUring) (k : Nat) :
      BatchUringStep s ⟨s.maxInFlight, s.sqReady + k, s.inFlight, s.completed, s.totalEnqueued + k⟩
  | flushBatch (s : BatchUring) (b : Nat)
      (hAvail : b ≤ s.sqReady)
      (hLim : s.inFlight + b ≤ s.maxInFlight) :
      BatchUringStep s ⟨s.maxInFlight, s.sqReady - b, s.inFlight + b, s.completed, s.totalEnqueued⟩
  | reapBatch (s : BatchUring) (c : Nat) (hIn : c ≤ s.inFlight) :
      BatchUringStep s ⟨s.maxInFlight, s.sqReady, s.inFlight - c, s.completed + c, s.totalEnqueued⟩

inductive BatchUringReach : BatchUring → BatchUring → Prop
  | refl (s : BatchUring) : BatchUringReach s s
  | step {s1 s2 s3 : BatchUring} : BatchUringReach s1 s2 → BatchUringStep s2 s3 → BatchUringReach s1 s3

def Statement : Prop :=
  ∀ (lim : Nat) (s : BatchUring),
    BatchUringReach ⟨lim, 0, 0, 0, 0⟩ s →
    s.inFlight ≤ lim ∧ s.sqReady + s.inFlight + s.completed = s.totalEnqueued

end Autoprize