namespace Autoprize

inductive ExpectPhase where
  | headersRecv | sent100 | bodyRead | finalSent
  deriving DecidableEq

structure ExpectState where
  phase      : ExpectPhase
  sentCont   : Bool
  bodyBytes  : Nat
  finalCount : Nat
  deriving DecidableEq

inductive Step : ExpectState -> ExpectState -> Prop where
  | send100 (s : ExpectState) :
      s.phase = .headersRecv ->
      Step s { s with phase := .sent100, sentCont := true }
  | rejectEarly (s : ExpectState) :
      s.phase = .headersRecv ->
      Step s { s with phase := .finalSent, finalCount := s.finalCount + 1 }
  | recvBody (s : ExpectState) (n : Nat) :
      s.phase = .sent100 -> n > 0 ->
      Step s { s with phase := .bodyRead, bodyBytes := s.bodyBytes + n }
  | sendFinal (s : ExpectState) :
      (s.phase = .sent100 ∨ s.phase = .bodyRead) ->
      Step s { s with phase := .finalSent, finalCount := s.finalCount + 1 }

inductive Reachable : ExpectState -> Prop where
  | base : Reachable { phase := .headersRecv, sentCont := false, bodyBytes := 0, finalCount := 0 }
  | step {s s' : ExpectState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.finalCount ≤ 1 ∧
    (s.sentCont = false -> s.bodyBytes = 0) ∧
    (s.phase = .finalSent -> s.finalCount = 1 ∧ ∀ s', ¬ Step s s')

end Autoprize
