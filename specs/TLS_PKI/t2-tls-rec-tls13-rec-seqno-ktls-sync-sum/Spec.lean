namespace Autoprize

structure PTls13RecSeqno9Pipe where
  sent : Nat
  pending : Nat

def PTls13RecSeqno9Flush (p : PTls13RecSeqno9Pipe) (k : Nat) : PTls13RecSeqno9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13RecSeqno9Pipe, ∀ k : Nat,
    (PTls13RecSeqno9Flush p k).sent + (PTls13RecSeqno9Flush p k).pending = p.sent + p.pending

end Autoprize
