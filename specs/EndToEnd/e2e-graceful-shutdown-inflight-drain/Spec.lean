namespace Autoprize

inductive SrvPhase where
  | running | draining | stopped
  deriving DecidableEq

structure DrainState where
  phase    : SrvPhase
  inFlight : Nat
  accepted : Nat
  finished : Nat
  deriving DecidableEq

inductive Step : DrainState -> DrainState -> Prop where
  | acceptReq (s : DrainState) :
      s.phase = .running ->
      Step s { s with inFlight := s.inFlight + 1, accepted := s.accepted + 1 }
  | finishReq (s : DrainState) :
      (s.phase = .running ∨ s.phase = .draining) -> s.inFlight > 0 ->
      Step s { s with inFlight := s.inFlight - 1, finished := s.finished + 1 }
  | sigterm (s : DrainState) :
      s.phase = .running ->
      Step s { s with phase := .draining }
  | halt (s : DrainState) :
      s.phase = .draining -> s.inFlight = 0 ->
      Step s { s with phase := .stopped }

inductive Reachable : DrainState -> Prop where
  | base : Reachable { phase := .running, inFlight := 0, accepted := 0, finished := 0 }
  | step {s s' : DrainState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.accepted = s.inFlight + s.finished ∧
    (s.phase = .stopped -> s.inFlight = 0 ∧ s.accepted = s.finished) ∧
    (s.phase = .stopped -> ∀ s', ¬ Step s s')

end Autoprize
