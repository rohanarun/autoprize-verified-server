namespace Autoprize

structure PTls13EofCloseNotify9Pipe where
  sent : Nat
  pending : Nat

def PTls13EofCloseNotify9Flush (p : PTls13EofCloseNotify9Pipe) (k : Nat) : PTls13EofCloseNotify9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13EofCloseNotify9Pipe, ∀ k : Nat,
    (PTls13EofCloseNotify9Flush p k).sent + (PTls13EofCloseNotify9Flush p k).pending = p.sent + p.pending

end Autoprize
