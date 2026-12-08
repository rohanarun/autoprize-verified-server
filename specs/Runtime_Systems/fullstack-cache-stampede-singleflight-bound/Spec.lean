namespace Autoprize

structure SingleflightState where
  inFlight  : Bool
  dbQueries : Nat
  waiters   : Nat

def arriveMiss (s : SingleflightState) : SingleflightState :=
  if s.inFlight then
    { s with waiters := s.waiters + 1 }
  else
    { inFlight := true, dbQueries := s.dbQueries + 1, waiters := s.waiters + 1 }

def burstMisses : Nat -> SingleflightState -> SingleflightState
  | 0, s => s
  | n + 1, s => burstMisses n (arriveMiss s)

def Statement : Prop :=
  ∀ (n : Nat),
    let sf := burstMisses n { inFlight := false, dbQueries := 0, waiters := 0 }
    sf.dbQueries ≤ 1 ∧ sf.waiters = n ∧ (0 < n -> sf.dbQueries = 1 ∧ sf.inFlight = true)

end Autoprize
