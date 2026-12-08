namespace Autoprize

inductive Mode where
  | closed   (fails : Nat)
  | open_    (cooldown : Nat)
  | halfOpen (inFlight : Nat)
  deriving DecidableEq

structure State where
  mode      : Mode
  forwarded : Nat

def initState : State :=
  { mode := .closed 0, forwarded := 0 }

inductive Step (threshold maxCooldown : Nat) : State -> State -> Prop where
  | closedOk (s : State) (f : Nat)
      (hMode : s.mode = .closed f) :
      Step threshold maxCooldown s { mode := .closed 0, forwarded := s.forwarded + 1 }
  | closedFail (s : State) (f : Nat)
      (hMode : s.mode = .closed f) :
      Step threshold maxCooldown s
        { mode := if f + 1 ≥ threshold then .open_ maxCooldown else .closed (f + 1)
          forwarded := s.forwarded + 1 }
  | openReject (s : State) (cd : Nat)
      (hMode : s.mode = .open_ cd) :
      Step threshold maxCooldown s s
  | openTick (s : State) (cd : Nat)
      (hMode : s.mode = .open_ (cd + 1)) :
      Step threshold maxCooldown s { s with mode := .open_ cd }
  | openToHalfOpen (s : State)
      (hMode : s.mode = .open_ 0) :
      Step threshold maxCooldown s { s with mode := .halfOpen 0 }
  | halfOpenSendProbe (s : State)
      (hMode : s.mode = .halfOpen 0) :
      Step threshold maxCooldown s { mode := .halfOpen 1, forwarded := s.forwarded + 1 }
  | halfOpenSuccess (s : State)
      (hMode : s.mode = .halfOpen 1) :
      Step threshold maxCooldown s { s with mode := .closed 0 }
  | halfOpenFail (s : State)
      (hMode : s.mode = .halfOpen 1) :
      Step threshold maxCooldown s { s with mode := .open_ maxCooldown }

inductive Reachable (threshold maxCooldown : Nat) : State -> Prop where
  | init : Reachable threshold maxCooldown initState
  | step {s s' : State} : Reachable threshold maxCooldown s -> Step threshold maxCooldown s s' -> Reachable threshold maxCooldown s'

/-- Circuit Breaker Safety Invariants for all threshold >= 1 and maxCooldown >= 1:
    (1) Closed failure count is always strictly < threshold;
    (2) Open cooldown is always <= maxCooldown, and no transition starting in Open ever increments forwarded;
    (3) HalfOpen in-flight probes never exceed 1. -/
def Statement : Prop :=
  ∀ (threshold maxCooldown : Nat), threshold ≥ 1 -> maxCooldown ≥ 1 ->
    (∀ s, Reachable threshold maxCooldown s ->
      (∀ f, s.mode = .closed f -> f < threshold) ∧
      (∀ cd, s.mode = .open_ cd -> cd ≤ maxCooldown) ∧
      (∀ k, s.mode = .halfOpen k -> k ≤ 1)) ∧
    (∀ s s' cd, Step threshold maxCooldown s s' -> s.mode = .open_ cd -> s'.forwarded = s.forwarded)

end Autoprize
