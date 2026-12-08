namespace Autoprize

structure Timer where
  id : Nat
  deadline : Nat

def expiredTimers (now : Nat) (ts : List Timer) : List Timer :=
  ts.filter (fun t => decide (t.deadline ≤ now))

def remainingTimers (now : Nat) (ts : List Timer) : List Timer :=
  ts.filter (fun t => decide (now < t.deadline))

def Statement : Prop :=
  ∀ (now : Nat) (ts : List Timer),
    (∀ t, t ∈ expiredTimers now ts → t.deadline ≤ now) ∧
    (∀ t, t ∈ remainingTimers now ts → now < t.deadline) ∧
    (expiredTimers now ts).length + (remainingTimers now ts).length = ts.length

end Autoprize