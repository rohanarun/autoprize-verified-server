namespace Autoprize

structure Task where
  tid  : Nat
  prio : Nat
  deriving DecidableEq

def ageOne (maxPrio : Nat) (t : Task) : Task :=
  { t with prio := min maxPrio (t.prio + 1) }

def ageAll (maxPrio : Nat) (q : List Task) : List Task :=
  q.map (ageOne maxPrio)

def ageTicks (maxPrio : Nat) : Nat -> List Task -> List Task
  | 0, q => q
  | k + 1, q => ageTicks maxPrio k (ageAll maxPrio q)

def pickBest : List Task -> Option Task
  | [] => none
  | t :: rest =>
      match pickBest rest with
      | none => some t
      | some best => if t.prio ≥ best.prio then some t else some best

/-- Aging Priority Scheduler Invariants:
    (1) On any non-empty queue, pickBest returns a task in the queue with maximal priority;
    (2) After maxPrio aging ticks, every task in the queue reaches priority >= maxPrio (or min with maxPrio = maxPrio). -/
def Statement : Prop :=
  (∀ q, q ≠ [] -> ∃ t, pickBest q = some t ∧ t ∈ q ∧ ∀ t' ∈ q, t'.prio ≤ t.prio) ∧
  (∀ maxPrio q, 0 < maxPrio -> ∀ t ∈ ageTicks maxPrio maxPrio q, t.prio = maxPrio)

end Autoprize
