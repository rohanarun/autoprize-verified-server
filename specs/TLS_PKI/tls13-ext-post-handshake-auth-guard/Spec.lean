namespace Autoprize

structure PhaState where
  clientOfferedPha : Bool
  handshakeDone : Bool
  certReqCount : Nat

inductive PhaStep : PhaState → PhaState → Prop where
  | finishHandshake (s : PhaState) (h : s.handshakeDone = false) :
      PhaStep s { clientOfferedPha := s.clientOfferedPha, handshakeDone := true, certReqCount := s.certReqCount }
  | sendCertReq (s : PhaState) (h1 : s.handshakeDone = true) (h2 : s.clientOfferedPha = true) :
      PhaStep s { clientOfferedPha := true, handshakeDone := true, certReqCount := s.certReqCount + 1 }

inductive PhaReach (offeredPha : Bool) : PhaState → Prop where
  | init : PhaReach offeredPha { clientOfferedPha := offeredPha, handshakeDone := false, certReqCount := 0 }
  | step {s1 s2} : PhaReach offeredPha s1 → PhaStep s1 s2 → PhaReach offeredPha s2

def Statement : Prop :=
  ∀ (offeredPha : Bool) (s : PhaState),
    PhaReach offeredPha s →
    (0 < s.certReqCount → s.clientOfferedPha = true ∧ s.handshakeDone = true)

end Autoprize