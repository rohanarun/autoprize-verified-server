namespace Autoprize

/-- A server's request queue with a fixed capacity: a request that arrives while it is full is dropped. -/
structure Queue where
  items : List Nat
  cap : Nat

def Queue.push (q : Queue) (r : Nat) : Queue :=
  if q.items.length < q.cap then { q with items := q.items ++ [r] } else q

def Queue.pop (q : Queue) : Option Nat × Queue :=
  match q.items with
  | [] => (none, q)
  | r :: rest => (some r, { q with items := rest })

inductive Op where
  | push (r : Nat)
  | pop

def Queue.apply (q : Queue) : Op → Queue
  | .push r => q.push r
  | .pop => q.pop.2

def run (q : Queue) (ops : List Op) : Queue := ops.foldl Queue.apply q

/-- No sequence of pushes and pops ever makes the queue hold more than its capacity,
and the queue serves requests in arrival order (popping a non-empty queue returns its oldest request). -/
def Statement : Prop :=
  (∀ (cap : Nat) (ops : List Op), (run ⟨[], cap⟩ ops).items.length ≤ cap) ∧
  (∀ (q : Queue) (r : Nat) (rest : List Nat), q.items = r :: rest → q.pop.1 = some r)

end Autoprize
