namespace Autoprize

inductive OpPhase where
  | queued
  | running
  | doneOk
  | failed
  | cancelled
  deriving DecidableEq

structure LinkedPair where
  first : OpPhase
  second : OpPhase

inductive LinkStep : LinkedPair → LinkedPair → Prop
  | startFirst (s : LinkedPair) (h : s.first = OpPhase.queued) :
      LinkStep s ⟨OpPhase.running, s.second⟩
  | finishFirstOk (s : LinkedPair) (h : s.first = OpPhase.running) :
      LinkStep s ⟨OpPhase.doneOk, s.second⟩
  | failFirst (s : LinkedPair) (h : s.first = OpPhase.running) :
      LinkStep s ⟨OpPhase.failed, s.second⟩
  | startSecond (s : LinkedPair) (h1 : s.first = OpPhase.doneOk) (h2 : s.second = OpPhase.queued) :
      LinkStep s ⟨OpPhase.doneOk, OpPhase.running⟩
  | finishSecondOk (s : LinkedPair) (h2 : s.second = OpPhase.running) :
      LinkStep s ⟨s.first, OpPhase.doneOk⟩
  | cancelSecond (s : LinkedPair) (h1 : s.first = OpPhase.failed) (h2 : s.second = OpPhase.queued) :
      LinkStep s ⟨OpPhase.failed, OpPhase.cancelled⟩

inductive LinkReach : LinkedPair → LinkedPair → Prop
  | refl (s : LinkedPair) : LinkReach s s
  | step {s1 s2 s3 : LinkedPair} : LinkReach s1 s2 → LinkStep s2 s3 → LinkReach s1 s3

def Statement : Prop :=
  ∀ s : LinkedPair,
    LinkReach ⟨OpPhase.queued, OpPhase.queued⟩ s →
    (s.second = OpPhase.running ∨ s.second = OpPhase.doneOk) →
    s.first = OpPhase.doneOk

end Autoprize