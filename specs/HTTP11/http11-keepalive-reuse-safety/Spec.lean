namespace Autoprize

inductive ConnPhase where
  | idle | inFlight | draining | closed
  deriving DecidableEq

structure ConnState where
  phase    : ConnPhase
  remBytes : Nat
  hasError : Bool
  deriving DecidableEq

inductive Step : ConnState -> ConnState -> Prop where
  | dispatch (s : ConnState) (bodyLen : Nat) :
      s.phase = .idle -> s.hasError = false ->
      Step s { phase := .inFlight, remBytes := bodyLen, hasError := false }
  | readBody (s : ConnState) (k : Nat) :
      (s.phase = .inFlight ∨ s.phase = .draining) -> k ≤ s.remBytes ->
      Step s { s with phase := .draining, remBytes := s.remBytes - k }
  | reuseIdle (s : ConnState) :
      (s.phase = .inFlight ∨ s.phase = .draining) ->
      s.remBytes = 0 -> s.hasError = false ->
      Step s { phase := .idle, remBytes := 0, hasError := false }
  | failClose (s : ConnState) :
      s.phase ≠ .closed ->
      Step s { phase := .closed, remBytes := s.remBytes, hasError := true }

inductive Reachable : ConnState -> Prop where
  | base : Reachable { phase := .idle, remBytes := 0, hasError := false }
  | step {s s' : ConnState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.phase = .idle -> s.remBytes = 0 ∧ s.hasError = false) ∧
    (s.phase = .closed -> ∀ s', ¬ Step s s')

end Autoprize
