namespace Autoprize

structure State where
  healthyOld : Nat
  healthyNew : Nat

inductive Step (desired maxUnavail : Nat) : State -> State -> Prop where
  | bringUpNew (s : State) :
      Step desired maxUnavail s { s with healthyNew := s.healthyNew + 1 }
  | drainOld (s : State)
      (hPos : s.healthyOld ≥ 1)
      (hAvail : (s.healthyOld - 1) + s.healthyNew + maxUnavail ≥ desired) :
      Step desired maxUnavail s { s with healthyOld := s.healthyOld - 1 }

inductive Reachable (desired maxUnavail : Nat) : State -> Prop where
  | init : Reachable desired maxUnavail { healthyOld := desired, healthyNew := 0 }
  | step {s s' : State} : Reachable desired maxUnavail s -> Step desired maxUnavail s s' -> Reachable desired maxUnavail s'

def Statement : Prop :=
  ∀ (desired maxUnavail : Nat) (s : State),
    Reachable desired maxUnavail s ->
    s.healthyOld + s.healthyNew + maxUnavail ≥ desired

end Autoprize
