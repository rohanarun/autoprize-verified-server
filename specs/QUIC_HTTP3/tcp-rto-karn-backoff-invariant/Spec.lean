namespace Autoprize

structure RtoState where
  srtt : Nat
  rto : Nat
  maxRto : Nat
  retries : Nat
  ambiguousSamples : Nat
  deriving DecidableEq, Repr

inductive RtoStep : RtoState → RtoState → Prop where
  | onTimeout (s : RtoState) :
      RtoStep s { s with retries := s.retries + 1, rto := min s.maxRto (2 * s.rto) }
  | onFreshAck (s : RtoState) (newSrtt newRto : Nat) (hCap : newRto ≤ s.maxRto) :
      RtoStep s { s with srtt := newSrtt, rto := newRto, retries := 0 }
  | onRetransAck (s : RtoState) :
      RtoStep s { s with retries := 0 }

inductive RtoReach : RtoState → RtoState → Prop where
  | refl (s : RtoState) : RtoReach s s
  | step {s1 s2 s3 : RtoState} : RtoStep s1 s2 → RtoReach s2 s3 → RtoReach s1 s3

def Statement : Prop :=
  (∀ s0 s1 : RtoState,
    s0.rto ≤ s0.maxRto →
    s0.ambiguousSamples = 0 →
    RtoReach s0 s1 →
    s1.rto ≤ s1.maxRto ∧ s1.maxRto = s0.maxRto ∧ s1.ambiguousSamples = 0) ∧
  (∀ s1 s2 : RtoState, RtoStep s1 s2 → s1.retries > 0 → s2.srtt ≠ s1.srtt → s2.retries = 0)

end Autoprize