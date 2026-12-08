namespace Autoprize

inductive ClosePhase where
  | established
  | finWait1
  | finWait2
  | closing
  | timeWait
  | closed
  deriving DecidableEq, Repr

structure CloseState where
  phase : ClosePhase
  localFinAcked : Bool
  peerFinRecvd : Bool
  deriving DecidableEq, Repr

inductive CloseStep : CloseState → CloseState → Prop where
  | sendFin (s : CloseState) (h : s.phase = .established) :
      CloseStep s { s with phase := .finWait1 }
  | recvFinAck (s : CloseState) (h : s.phase = .finWait1) :
      CloseStep s { s with phase := .finWait2, localFinAcked := true }
  | recvPeerFinSimult (s : CloseState) (h : s.phase = .finWait1) :
      CloseStep s { s with phase := .closing, peerFinRecvd := true }
  | recvPeerFinAfterAck (s : CloseState) (h : s.phase = .finWait2) :
      CloseStep s { s with phase := .timeWait, peerFinRecvd := true }
  | recvFinAckInClosing (s : CloseState) (h : s.phase = .closing) :
      CloseStep s { s with phase := .timeWait, localFinAcked := true }
  | expire2Msl (s : CloseState) (h : s.phase = .timeWait) :
      CloseStep s { s with phase := .closed }

inductive CloseReach : CloseState → CloseState → Prop where
  | refl (s : CloseState) : CloseReach s s
  | step {s1 s2 s3 : CloseState} : CloseStep s1 s2 → CloseReach s2 s3 → CloseReach s1 s3

def Statement : Prop :=
  (∀ s : CloseState,
    CloseReach { phase := .established, localFinAcked := false, peerFinRecvd := false } s →
    (s.phase = .timeWait ∨ s.phase = .closed) →
    s.localFinAcked = true ∧ s.peerFinRecvd = true) ∧
  (∀ s1 s2 : CloseState, s1.phase = .closed → CloseReach s1 s2 → s2 = s1)

end Autoprize