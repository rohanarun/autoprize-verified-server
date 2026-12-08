namespace Autoprize

structure RlState where
  now : Nat
  log : List Nat
  deriving DecidableEq

def pruneLog (win now : Nat) (log : List Nat) : List Nat :=
  log.filter (fun t => decide (now - win ≤ t ∧ t ≤ now))

inductive Step (win limit : Nat) : RlState -> RlState -> Prop where
  | tick (s : RlState) (dt : Nat) :
      Step win limit s { now := s.now + dt, log := pruneLog win (s.now + dt) s.log }
  | admit (s : RlState) :
      (pruneLog win s.now s.log).length < limit ->
      Step win limit s { now := s.now, log := s.now :: pruneLog win s.now s.log }

inductive Reachable (win limit : Nat) : RlState -> Prop where
  | base : Reachable win limit { now := 0, log := [] }
  | step {s s' : RlState} : Reachable win limit s -> Step win limit s s' -> Reachable win limit s'

def Statement : Prop :=
  ∀ win limit s, Reachable win limit s ->
    s.log.length ≤ limit ∧
    (∀ t ∈ s.log, s.now - win ≤ t ∧ t ≤ s.now)

end Autoprize
