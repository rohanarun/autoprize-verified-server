namespace Autoprize

structure HealthState where
  healthy    : Bool
  okStreak   : Nat
  failStreak : Nat
  routed     : Nat
  deriving DecidableEq

inductive Step (rise fall : Nat) : HealthState -> HealthState -> Prop where
  | probeOk (s : HealthState) :
      Step rise fall s {
        healthy := if s.okStreak + 1 ≥ rise then true else s.healthy
        okStreak := s.okStreak + 1
        failStreak := 0
        routed := s.routed }
  | probeFail (s : HealthState) :
      Step rise fall s {
        healthy := if s.failStreak + 1 ≥ fall then false else s.healthy
        okStreak := 0
        failStreak := s.failStreak + 1
        routed := s.routed }
  | routeReq (s : HealthState) :
      s.healthy = true ->
      Step rise fall s { s with routed := s.routed + 1 }

inductive Reachable (rise fall : Nat) : HealthState -> Prop where
  | base : Reachable rise fall { healthy := false, okStreak := 0, failStreak := 0, routed := 0 }
  | step {s s' : HealthState} : Reachable rise fall s -> Step rise fall s s' -> Reachable rise fall s'

def Statement : Prop :=
  ∀ rise fall s, Reachable rise fall s ->
    (s.okStreak = 0 ∨ s.failStreak = 0) ∧
    (∀ s', Step rise fall s s' -> s.healthy = false -> s'.routed = s.routed)

end Autoprize
