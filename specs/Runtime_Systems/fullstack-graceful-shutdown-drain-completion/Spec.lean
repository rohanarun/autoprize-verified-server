namespace Autoprize

inductive ServerPhase where
  | running
  | draining
  | stopped
  deriving DecidableEq

inductive ShutdownOp where
  | acceptReq
  | finishReq
  | beginDrain
  | flushWal
  | finalizeStop

structure ShutdownState where
  phase              : ServerPhase
  inFlight           : Nat
  walFlushed         : Bool
  acceptedAfterDrain : Nat

def stepShutdown (s : ShutdownState) : ShutdownOp -> ShutdownState
  | .acceptReq =>
      match s.phase with
      | .running => { s with inFlight := s.inFlight + 1, walFlushed := false }
      | _ => s
  | .finishReq =>
      if 0 < s.inFlight then { s with inFlight := s.inFlight - 1 } else s
  | .beginDrain =>
      match s.phase with
      | .running => { s with phase := .draining }
      | _ => s
  | .flushWal =>
      if s.inFlight = 0 then { s with walFlushed := true } else s
  | .finalizeStop =>
      if s.phase = .draining && s.inFlight = 0 && s.walFlushed then
        { s with phase := .stopped }
      else s

def runShutdown (ops : List ShutdownOp) : ShutdownState :=
  ops.foldl stepShutdown
    { phase := .running, inFlight := 0, walFlushed := true, acceptedAfterDrain := 0 }

def Statement : Prop :=
  ∀ (ops : List ShutdownOp),
    let sf := runShutdown ops
    (sf.phase = .stopped -> sf.inFlight = 0 ∧ sf.walFlushed = true) ∧
    sf.acceptedAfterDrain = 0

end Autoprize
