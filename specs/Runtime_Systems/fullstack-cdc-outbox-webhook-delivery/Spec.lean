namespace Autoprize

inductive OutboxOp where
  | commitEvent
  | dispatchOk
  | workerRestart

structure OutboxState where
  totalCommitted : Nat
  outboxPending  : Nat
  delivered      : Nat
  restarts       : Nat

def stepOutbox (s : OutboxState) : OutboxOp -> OutboxState
  | .commitEvent =>
      { s with totalCommitted := s.totalCommitted + 1, outboxPending := s.outboxPending + 1 }
  | .dispatchOk =>
      if 0 < s.outboxPending then
        { s with outboxPending := s.outboxPending - 1, delivered := s.delivered + 1 }
      else s
  | .workerRestart =>
      { s with restarts := s.restarts + 1 }

def runOutbox (ops : List OutboxOp) : OutboxState :=
  ops.foldl stepOutbox
    { totalCommitted := 0, outboxPending := 0, delivered := 0, restarts := 0 }

def Statement : Prop :=
  ∀ (ops : List OutboxOp),
    let sf := runOutbox ops
    sf.outboxPending + sf.delivered = sf.totalCommitted

end Autoprize
