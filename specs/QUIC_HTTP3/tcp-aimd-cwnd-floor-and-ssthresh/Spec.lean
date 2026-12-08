namespace Autoprize

structure AimdState where
  minCwnd : Nat
  cwnd : Nat
  ssthresh : Nat
  deriving DecidableEq, Repr

inductive AimdStep : AimdState → AimdState → Prop where
  | slowStartAck (s : AimdState) (h : s.cwnd < s.ssthresh) :
      AimdStep s { s with cwnd := s.cwnd + 1 }
  | congAvoidAck (s : AimdState) (h : s.ssthresh ≤ s.cwnd) :
      AimdStep s { s with cwnd := s.cwnd + 1 }
  | fastRetransmit (s : AimdState) :
      AimdStep s { s with ssthresh := max s.minCwnd (s.cwnd / 2), cwnd := max s.minCwnd (s.cwnd / 2) }
  | rtoTimeout (s : AimdState) :
      AimdStep s { s with ssthresh := max s.minCwnd (s.cwnd / 2), cwnd := s.minCwnd }

inductive AimdReach : AimdState → AimdState → Prop where
  | refl (s : AimdState) : AimdReach s s
  | step {s1 s2 s3 : AimdState} : AimdStep s1 s2 → AimdReach s2 s3 → AimdReach s1 s3

def Statement : Prop :=
  ∀ s0 s1 : AimdState,
    1 ≤ s0.minCwnd →
    s0.minCwnd ≤ s0.cwnd →
    s0.minCwnd ≤ s0.ssthresh →
    AimdReach s0 s1 →
    s1.minCwnd = s0.minCwnd ∧ s1.minCwnd ≤ s1.cwnd ∧ s1.minCwnd ≤ s1.ssthresh

end Autoprize