namespace Autoprize

structure State where
  cwnd     : Nat
  ssthresh : Nat
  inFlight : Nat

def initState (mss : Nat) : State :=
  { cwnd := mss, ssthresh := 64 * mss, inFlight := 0 }

def onTripleDup (mss rwnd : Nat) (s : State) : State :=
  let newSS := max (2 * mss) (s.inFlight / 2)
  { cwnd := newSS, ssthresh := newSS, inFlight := min s.inFlight (min newSS rwnd) }

def onTimeout (mss : Nat) (s : State) : State :=
  let newSS := max (2 * mss) (s.inFlight / 2)
  { cwnd := mss, ssthresh := newSS, inFlight := 0 }

inductive Step (mss rwnd : Nat) : State -> State -> Prop where
  | sendSeg (s : State) (bytes : Nat)
      (hBound : s.inFlight + bytes ≤ min s.cwnd rwnd) :
      Step mss rwnd s { s with inFlight := s.inFlight + bytes }
  | ackSlowStart (s : State) (acked : Nat)
      (hAck : acked ≤ s.inFlight)
      (hSS : s.cwnd < s.ssthresh) :
      Step mss rwnd s { s with cwnd := s.cwnd + mss, inFlight := s.inFlight - acked }
  | ackCongAvoid (s : State) (acked : Nat)
      (hAck : acked ≤ s.inFlight)
      (hCA : s.cwnd ≥ s.ssthresh) :
      Step mss rwnd s { s with cwnd := s.cwnd + max 1 (mss * mss / s.cwnd), inFlight := s.inFlight - acked }
  | tripleDupAck (s : State) :
      Step mss rwnd s (onTripleDup mss rwnd s)
  | timeout (s : State) :
      Step mss rwnd s (onTimeout mss s)

inductive Reachable (mss rwnd : Nat) : State -> Prop where
  | init : Reachable mss rwnd (initState mss)
  | step {s s' : State} : Reachable mss rwnd s -> Step mss rwnd s s' -> Reachable mss rwnd s'

/-- TCP Reno Congestion Control Invariants for all mss >= 1 and rwnd >= mss. -/
def Statement : Prop :=
  ∀ (mss rwnd : Nat), mss ≥ 1 -> rwnd ≥ mss ->
    ∀ s, Reachable mss rwnd s ->
      s.cwnd ≥ mss ∧
      s.ssthresh ≥ 2 * mss ∧
      s.inFlight ≤ min s.cwnd rwnd

end Autoprize
