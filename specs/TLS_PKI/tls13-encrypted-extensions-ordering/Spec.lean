namespace Autoprize

inductive FlightPhase where
  | init | sentSH | sentEE | sentCert | sentCV | sentFin
  deriving DecidableEq

structure FlightState where
  phase       : FlightPhase
  sawEE       : Bool
  sawCert     : Bool
  sawCV       : Bool
  appDataSent : Nat
  deriving DecidableEq

inductive Step : FlightState -> FlightState -> Prop where
  | sendSH (s : FlightState) :
      s.phase = .init -> Step s { s with phase := .sentSH }
  | sendEE (s : FlightState) :
      s.phase = .sentSH -> Step s { s with phase := .sentEE, sawEE := true }
  | sendCert (s : FlightState) :
      s.phase = .sentEE -> Step s { s with phase := .sentCert, sawCert := true }
  | sendCV (s : FlightState) :
      s.phase = .sentCert -> Step s { s with phase := .sentCV, sawCV := true }
  | sendFin (s : FlightState) :
      s.phase = .sentCV -> Step s { s with phase := .sentFin }
  | sendApp (s : FlightState) (n : Nat) :
      s.phase = .sentFin -> Step s { s with appDataSent := s.appDataSent + n }

inductive Reachable : FlightState -> Prop where
  | base : Reachable { phase := .init, sawEE := false, sawCert := false, sawCV := false, appDataSent := 0 }
  | step {s s' : FlightState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.phase ≠ .sentFin -> s.appDataSent = 0) ∧
    (s.phase = .sentFin -> s.sawEE = true ∧ s.sawCert = true ∧ s.sawCV = true)

end Autoprize
