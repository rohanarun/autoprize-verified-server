namespace Autoprize

inductive H2Phase where
  | idle | openS | halfLocal | halfRemote | closed
  deriving DecidableEq

structure StreamState where
  phase     : H2Phase
  dataBytes : Nat
  deriving DecidableEq

inductive Step : StreamState -> StreamState -> Prop where
  | openHeaders (s : StreamState) :
      s.phase = .idle ->
      Step s { s with phase := .openS }
  | recvData (s : StreamState) (n : Nat) :
      (s.phase = .openS ∨ s.phase = .halfLocal) ->
      Step s { s with dataBytes := s.dataBytes + n }
  | endRemote (s : StreamState) :
      (s.phase = .openS ∨ s.phase = .halfLocal) ->
      Step s { s with phase := if s.phase = .openS then .halfRemote else .closed }
  | endLocal (s : StreamState) :
      (s.phase = .openS ∨ s.phase = .halfRemote) ->
      Step s { s with phase := if s.phase = .openS then .halfLocal else .closed }
  | rstStream (s : StreamState) :
      s.phase ≠ .idle -> s.phase ≠ .closed ->
      Step s { s with phase := .closed }

inductive Reachable : StreamState -> Prop where
  | base : Reachable { phase := .idle, dataBytes := 0 }
  | step {s s' : StreamState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.phase = .idle -> s.dataBytes = 0) ∧
    (s.phase = .closed -> ∀ s', ¬ Step s s')

end Autoprize
