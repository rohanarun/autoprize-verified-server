namespace Autoprize

structure PTls13EarlyExporter9Pipe where
  sent : Nat
  pending : Nat

def PTls13EarlyExporter9Flush (p : PTls13EarlyExporter9Pipe) (k : Nat) : PTls13EarlyExporter9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13EarlyExporter9Pipe, ∀ k : Nat,
    (PTls13EarlyExporter9Flush p k).sent + (PTls13EarlyExporter9Flush p k).pending = p.sent + p.pending

end Autoprize
