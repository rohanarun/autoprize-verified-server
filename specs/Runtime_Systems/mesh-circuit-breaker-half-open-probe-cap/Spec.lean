namespace Autoprize

inductive CbMode where
  | closed
  | openMode
  | halfOpen
  deriving DecidableEq, Repr

structure CbState where
  mode : CbMode
  maxProbes : Nat
  inFlightProbes : Nat
  deriving DecidableEq, Repr

inductive CbStep : CbState → CbState → Prop where
  | tripOpen (s : CbState) (h : s.mode = .closed) :
      CbStep s { s with mode := .openMode, inFlightProbes := 0 }
  | enterHalfOpen (s : CbState) (h : s.mode = .openMode) :
      CbStep s { s with mode := .halfOpen, inFlightProbes := 0 }
  | admitProbe (s : CbState) (h : s.mode = .halfOpen) (hCap : s.inFlightProbes < s.maxProbes) :
      CbStep s { s with inFlightProbes := s.inFlightProbes + 1 }
  | probeSuccess (s : CbState) (h : s.mode = .halfOpen) (hPos : 0 < s.inFlightProbes) :
      CbStep s { s with mode := .closed, inFlightProbes := 0 }
  | probeFailure (s : CbState) (h : s.mode = .halfOpen) (hPos : 0 < s.inFlightProbes) :
      CbStep s { s with mode := .openMode, inFlightProbes := 0 }

inductive CbReach : CbState → CbState → Prop where
  | refl (s : CbState) : CbReach s s
  | step {s1 s2 s3 : CbState} : CbStep s1 s2 → CbReach s2 s3 → CbReach s1 s3

def Statement : Prop :=
  ∀ (maxP : Nat) (s : CbState),
    CbReach { mode := .closed, maxProbes := maxP, inFlightProbes := 0 } s →
    s.inFlightProbes ≤ maxP ∧
    (s.mode = .openMode → s.inFlightProbes = 0) ∧
    (s.mode = .closed → s.inFlightProbes = 0)

end Autoprize