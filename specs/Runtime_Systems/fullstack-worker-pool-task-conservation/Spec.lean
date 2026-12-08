namespace Autoprize

inductive WorkerOp where
  | submit
  | start
  | complete
  | fail
  | cancelQueued

structure WorkerPool where
  workers   : Nat
  submitted : Nat
  queued    : Nat
  inFlight  : Nat
  completed : Nat
  failed    : Nat
  cancelled : Nat

def stepWorker (s : WorkerPool) : WorkerOp -> WorkerPool
  | .submit =>
      { s with submitted := s.submitted + 1, queued := s.queued + 1 }
  | .start =>
      if 0 < s.queued && s.inFlight < s.workers then
        { s with queued := s.queued - 1, inFlight := s.inFlight + 1 }
      else s
  | .complete =>
      if 0 < s.inFlight then
        { s with inFlight := s.inFlight - 1, completed := s.completed + 1 }
      else s
  | .fail =>
      if 0 < s.inFlight then
        { s with inFlight := s.inFlight - 1, failed := s.failed + 1 }
      else s
  | .cancelQueued =>
      if 0 < s.queued then
        { s with queued := s.queued - 1, cancelled := s.cancelled + 1 }
      else s

def runWorker (workers : Nat) (ops : List WorkerOp) : WorkerPool :=
  ops.foldl stepWorker
    { workers := workers, submitted := 0, queued := 0, inFlight := 0
      completed := 0, failed := 0, cancelled := 0 }

def Statement : Prop :=
  ∀ (workers : Nat) (ops : List WorkerOp),
    let sf := runWorker workers ops
    sf.inFlight ≤ workers ∧
    sf.queued + sf.inFlight + sf.completed + sf.failed + sf.cancelled = sf.submitted

end Autoprize
