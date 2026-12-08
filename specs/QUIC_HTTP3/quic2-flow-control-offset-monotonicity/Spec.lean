namespace Autoprize

structure FlowState where
  connSent : Nat
  connMaxData : Nat
  deriving DecidableEq, Repr

inductive FlowStep : FlowState → FlowState → Prop where
  | sendData (s : FlowState) (n : Nat) (h : s.connSent + n ≤ s.connMaxData) :
      FlowStep s { s with connSent := s.connSent + n }
  | recvMaxData (s : FlowState) (limit : Nat) :
      FlowStep s { s with connMaxData := max s.connMaxData limit }

inductive FlowReach : FlowState → FlowState → Prop where
  | refl (s : FlowState) : FlowReach s s
  | step {s1 s2 s3 : FlowState} : FlowStep s1 s2 → FlowReach s2 s3 → FlowReach s1 s3

def Statement : Prop :=
  ∀ s0 s1 : FlowState,
    s0.connSent ≤ s0.connMaxData →
    FlowReach s0 s1 →
    s1.connSent ≤ s1.connMaxData ∧ s0.connMaxData ≤ s1.connMaxData ∧ s0.connSent ≤ s1.connSent

end Autoprize