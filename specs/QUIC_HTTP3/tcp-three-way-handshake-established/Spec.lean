namespace Autoprize

inductive TcpPhase where
  | closed
  | listen
  | synSent
  | synRecv
  | established
  deriving DecidableEq, Repr

structure HandshakeState where
  clientPhase : TcpPhase
  serverPhase : TcpPhase
  isnC : Nat
  isnS : Nat
  clientAck : Nat
  serverAck : Nat
  deriving DecidableEq, Repr

inductive HsStep : HandshakeState → HandshakeState → Prop where
  | sendSyn (s : HandshakeState)
      (hc : s.clientPhase = .closed) (hs : s.serverPhase = .listen) :
      HsStep s { s with clientPhase := .synSent }
  | recvSynSendSynAck (s : HandshakeState)
      (hc : s.clientPhase = .synSent) (hs : s.serverPhase = .listen) :
      HsStep s { s with serverPhase := .synRecv, serverAck := s.isnC + 1 }
  | recvSynAckSendAck (s : HandshakeState)
      (hc : s.clientPhase = .synSent) (hs : s.serverPhase = .synRecv)
      (hAck : s.serverAck = s.isnC + 1) :
      HsStep s { s with clientPhase := .established, clientAck := s.isnS + 1 }
  | recvFinalAck (s : HandshakeState)
      (hc : s.clientPhase = .established) (hs : s.serverPhase = .synRecv)
      (hAck : s.clientAck = s.isnS + 1) :
      HsStep s { s with serverPhase := .established }

inductive HsReach : HandshakeState → HandshakeState → Prop where
  | refl (s : HandshakeState) : HsReach s s
  | step {s1 s2 s3 : HandshakeState} : HsStep s1 s2 → HsReach s2 s3 → HsReach s1 s3

def initHs (isnC isnS : Nat) : HandshakeState :=
  { clientPhase := .closed, serverPhase := .listen, isnC := isnC, isnS := isnS, clientAck := 0, serverAck := 0 }

def Statement : Prop :=
  ∀ (isnC isnS : Nat) (s : HandshakeState),
    HsReach (initHs isnC isnS) s →
    s.clientPhase = .established →
    s.serverPhase = .established →
    s.clientAck = isnS + 1 ∧ s.serverAck = isnC + 1

end Autoprize