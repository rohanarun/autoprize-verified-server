namespace Autoprize

inductive QuicPhase where
  | handshake | established | closing | draining | closed
  deriving DecidableEq

structure QuicConn where
  phase      : QuicPhase
  appFrames  : Nat
  closeSent  : Bool
  deriving DecidableEq

inductive Step : QuicConn -> QuicConn -> Prop where
  | completeHs (s : QuicConn) :
      s.phase = .handshake ->
      Step s { s with phase := .established }
  | sendApp (s : QuicConn) :
      s.phase = .established ->
      Step s { s with appFrames := s.appFrames + 1 }
  | enterClosing (s : QuicConn) :
      (s.phase = .handshake ∨ s.phase = .established) ->
      Step s { s with phase := .closing, closeSent := true }
  | enterDraining (s : QuicConn) :
      (s.phase = .handshake ∨ s.phase = .established ∨ s.phase = .closing) ->
      Step s { s with phase := .draining }
  | finishClose (s : QuicConn) :
      (s.phase = .closing ∨ s.phase = .draining) ->
      Step s { s with phase := .closed }

inductive Reachable : QuicConn -> Prop where
  | base : Reachable { phase := .handshake, appFrames := 0, closeSent := false }
  | step {s s' : QuicConn} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s s', Reachable s ->
    (s.phase = .closing ∨ s.phase = .draining ∨ s.phase = .closed) ->
    Step s s' ->
    (s'.phase ≠ .handshake ∧ s'.phase ≠ .established ∧ s'.appFrames = s.appFrames)

end Autoprize
