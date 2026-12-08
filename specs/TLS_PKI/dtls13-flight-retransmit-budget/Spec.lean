namespace Autoprize

inductive FlightStatus where
  | pending
  | acked
  | aborted
deriving DecidableEq

structure FlightState where
  status : FlightStatus
  retries : Nat

inductive FlightStep (maxRetries : Nat) : FlightState → FlightState → Prop where
  | retransmit (s : FlightState) (h1 : s.status = .pending) (h2 : s.retries < maxRetries) :
      FlightStep maxRetries s { status := .pending, retries := s.retries + 1 }
  | exhaust (s : FlightState) (h1 : s.status = .pending) (h2 : s.retries = maxRetries) :
      FlightStep maxRetries s { status := .aborted, retries := s.retries }
  | receiveAck (s : FlightState) (h1 : s.status = .pending) :
      FlightStep maxRetries s { status := .acked, retries := s.retries }

inductive FlightReach (maxRetries : Nat) : FlightState → Prop where
  | init : FlightReach maxRetries { status := .pending, retries := 0 }
  | step {s1 s2} : FlightReach maxRetries s1 → FlightStep maxRetries s1 s2 → FlightReach maxRetries s2

def Statement : Prop :=
  ∀ (maxRetries : Nat) (s : FlightState),
    FlightReach maxRetries s →
    s.retries ≤ maxRetries ∧
    (s.status = .aborted → s.retries = maxRetries)

end Autoprize