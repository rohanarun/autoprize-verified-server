namespace Autoprize

inductive DrainPhase where
  | serving
  | draining
  | stopped
  deriving DecidableEq, Repr

structure DrainState where
  phase : DrainPhase
  inFlight : Nat
  acceptedDuringDrain : Nat
  deriving DecidableEq, Repr

inductive DrainStep : DrainState → DrainState → Prop where
  | startReq (s : DrainState) (h : s.phase = .serving) :
      DrainStep s { s with inFlight := s.inFlight + 1 }
  | finishReq (s : DrainState) (hPos : 0 < s.inFlight) (hNotStop : s.phase ≠ .stopped) :
      DrainStep s { s with inFlight := s.inFlight - 1 }
  | beginDrain (s : DrainState) (h : s.phase = .serving) :
      DrainStep s { s with phase := .draining }
  | finishDrain (s : DrainState) (h : s.phase = .draining) (hZero : s.inFlight = 0) :
      DrainStep s { s with phase := .stopped }

inductive DrainReach : DrainState → DrainState → Prop where
  | refl (s : DrainState) : DrainReach s s
  | step {s1 s2 s3 : DrainState} : DrainStep s1 s2 → DrainReach s2 s3 → DrainReach s1 s3

def Statement : Prop :=
  ∀ s : DrainState,
    DrainReach { phase := .serving, inFlight := 0, acceptedDuringDrain := 0 } s →
    s.acceptedDuringDrain = 0 ∧ (s.phase = .stopped → s.inFlight = 0)

end Autoprize