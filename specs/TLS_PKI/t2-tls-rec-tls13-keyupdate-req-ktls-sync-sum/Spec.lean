namespace Autoprize

structure PTls13KeyupdateReq9Pipe where
  sent : Nat
  pending : Nat

def PTls13KeyupdateReq9Flush (p : PTls13KeyupdateReq9Pipe) (k : Nat) : PTls13KeyupdateReq9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13KeyupdateReq9Pipe, ∀ k : Nat,
    (PTls13KeyupdateReq9Flush p k).sent + (PTls13KeyupdateReq9Flush p k).pending = p.sent + p.pending

end Autoprize
