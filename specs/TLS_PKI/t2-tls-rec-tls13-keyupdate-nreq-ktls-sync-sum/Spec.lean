namespace Autoprize

structure PTls13KeyupdateNreq9Pipe where
  sent : Nat
  pending : Nat

def PTls13KeyupdateNreq9Flush (p : PTls13KeyupdateNreq9Pipe) (k : Nat) : PTls13KeyupdateNreq9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13KeyupdateNreq9Pipe, ∀ k : Nat,
    (PTls13KeyupdateNreq9Flush p k).sent + (PTls13KeyupdateNreq9Flush p k).pending = p.sent + p.pending

end Autoprize
