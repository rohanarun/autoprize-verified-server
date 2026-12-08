namespace Autoprize

structure State where
  now         : Nat
  fails       : Nat
  lockedUntil : Nat
  logins      : List Nat   -- timestamps of accepted logins

def initState : State :=
  { now := 0, fails := 0, lockedUntil := 0, logins := [] }

inductive Step (maxFails lockDur : Nat) : State -> State -> Prop where
  | tick (s : State) (dt : Nat) :
      Step maxFails lockDur s { s with now := s.now + dt }
  | loginOk (s : State)
      (hUnlocked : s.lockedUntil ≤ s.now) :
      Step maxFails lockDur s { s with fails := 0, logins := s.now :: s.logins }
  | loginFail (s : State)
      (hUnlocked : s.lockedUntil ≤ s.now) :
      Step maxFails lockDur s
        { s with
          fails       := if s.fails + 1 ≥ maxFails then 0 else s.fails + 1
          lockedUntil := if s.fails + 1 ≥ maxFails then s.now + lockDur else s.lockedUntil }

inductive Reachable (maxFails lockDur : Nat) : State -> Prop where
  | init : Reachable maxFails lockDur initState
  | step {s s' : State} : Reachable maxFails lockDur s -> Step maxFails lockDur s s' -> Reachable maxFails lockDur s'

def Statement : Prop :=
  ∀ (maxFails lockDur : Nat), maxFails ≥ 1 ->
    ∀ s, Reachable maxFails lockDur s ->
      s.fails < maxFails ∧
      (∀ t ∈ s.logins, t ≤ s.now)

end Autoprize
