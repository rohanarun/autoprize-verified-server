namespace Autoprize

structure PathState where
  challengeToken : Nat
  validated : Bool
  challengeEchoed : Bool
  recvBytes : Nat
  sentBytes : Nat
  deriving DecidableEq, Repr

inductive PathStep : PathState → PathState → Prop where
  | recvPacket (s : PathState) (n : Nat) :
      PathStep s { s with recvBytes := s.recvBytes + n }
  | sendUnvalidated (s : PathState) (n : Nat)
      (hUnval : s.validated = false)
      (hCap : s.sentBytes + n ≤ 3 * s.recvBytes) :
      PathStep s { s with sentBytes := s.sentBytes + n }
  | recvPathResponse (s : PathState) (tok : Nat) (n : Nat)
      (hMatch : tok = s.challengeToken) :
      PathStep s {
        s with
        validated := true
        challengeEchoed := true
        recvBytes := s.recvBytes + n
      }
  | sendValidated (s : PathState) (n : Nat) (hVal : s.validated = true) :
      PathStep s { s with sentBytes := s.sentBytes + n }

inductive PathReach : PathState → PathState → Prop where
  | refl (s : PathState) : PathReach s s
  | step {s1 s2 s3 : PathState} : PathStep s1 s2 → PathReach s2 s3 → PathReach s1 s3

def initPath (tok : Nat) : PathState :=
  { challengeToken := tok, validated := false, challengeEchoed := false, recvBytes := 0, sentBytes := 0 }

def Statement : Prop :=
  ∀ (tok : Nat) (s : PathState),
    PathReach (initPath tok) s →
    (s.validated = false → s.sentBytes ≤ 3 * s.recvBytes) ∧
    (s.validated = true → s.challengeEchoed = true)

end Autoprize