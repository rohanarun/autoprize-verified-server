namespace Autoprize

structure PoolState where
  queued : Nat
  inFlight : Nat
  completed : Nat
  shuttingDown : Bool

inductive PoolStep : PoolState → PoolState → Prop
  | submit (s : PoolState) (hOpen : s.shuttingDown = false) :
      PoolStep s ⟨s.queued + 1, s.inFlight, s.completed, false⟩
  | beginShutdown (s : PoolState) :
      PoolStep s ⟨s.queued, s.inFlight, s.completed, true⟩
  | dispatch (s : PoolState) (hQ : s.queued > 0) :
      PoolStep s ⟨s.queued - 1, s.inFlight + 1, s.completed, s.shuttingDown⟩
  | complete (s : PoolState) (hF : s.inFlight > 0) :
      PoolStep s ⟨s.queued, s.inFlight - 1, s.completed + 1, s.shuttingDown⟩

inductive PoolReach : PoolState → PoolState → Prop
  | refl (s : PoolState) : PoolReach s s
  | step {s1 s2 s3 : PoolState} : PoolReach s1 s2 → PoolStep s2 s3 → PoolReach s1 s3

def Statement : Prop :=
  ∀ s1 s2 : PoolState,
    s1.shuttingDown = true →
    PoolReach s1 s2 →
    s2.shuttingDown = true ∧
    s2.queued + s2.inFlight ≤ s1.queued + s1.inFlight ∧
    s2.queued + s2.inFlight + s2.completed = s1.queued + s1.inFlight + s1.completed

end Autoprize