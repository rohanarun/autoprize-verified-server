namespace Autoprize

structure RcvState where
  totalBuf : Nat
  mss : Nat
  appRead : Nat
  rcvNxt : Nat
  advRight : Nat
  deriving DecidableEq, Repr

inductive RcvStep : RcvState → RcvState → Prop where
  | recvBytes (s : RcvState) (k : Nat) (h : s.rcvNxt + k ≤ s.advRight) :
      RcvStep s { s with rcvNxt := s.rcvNxt + k }
  | appConsume (s : RcvState) (k : Nat) (h : s.appRead + k ≤ s.rcvNxt) :
      RcvStep s { s with appRead := s.appRead + k }
  | advertiseWin (s : RcvState)
      (hThresh : s.advRight + min s.mss (s.totalBuf / 2) ≤ s.appRead + s.totalBuf) :
      RcvStep s { s with advRight := s.appRead + s.totalBuf }

inductive RcvReach : RcvState → RcvState → Prop where
  | refl (s : RcvState) : RcvReach s s
  | step {s1 s2 s3 : RcvState} : RcvStep s1 s2 → RcvReach s2 s3 → RcvReach s1 s3

def Statement : Prop :=
  ∀ (totalBuf mss : Nat) (s : RcvState),
    RcvReach { totalBuf := totalBuf, mss := mss, appRead := 0, rcvNxt := 0, advRight := totalBuf } s →
    s.appRead ≤ s.rcvNxt ∧
    s.rcvNxt ≤ s.advRight ∧
    s.advRight ≤ s.appRead + s.totalBuf ∧
    totalBuf ≤ s.advRight

end Autoprize