namespace Autoprize

inductive WhQueueOp where
  | enqueue
  | deliverOk
  | moveToDlq

structure WhQueueState where
  enqueued  : Nat
  pending   : Nat
  delivered : Nat
  dlq       : Nat

def stepWhQueue (s : WhQueueState) : WhQueueOp -> WhQueueState
  | .enqueue => { s with enqueued := s.enqueued + 1, pending := s.pending + 1 }
  | .deliverOk =>
      if 0 < s.pending then
        { s with pending := s.pending - 1, delivered := s.delivered + 1 }
      else s
  | .moveToDlq =>
      if 0 < s.pending then
        { s with pending := s.pending - 1, dlq := s.dlq + 1 }
      else s

def runWhQueue (ops : List WhQueueOp) : WhQueueState :=
  ops.foldl stepWhQueue { enqueued := 0, pending := 0, delivered := 0, dlq := 0 }

def Statement : Prop :=
  ∀ (ops : List WhQueueOp),
    let sf := runWhQueue ops
    sf.pending + sf.delivered + sf.dlq = sf.enqueued

end Autoprize
