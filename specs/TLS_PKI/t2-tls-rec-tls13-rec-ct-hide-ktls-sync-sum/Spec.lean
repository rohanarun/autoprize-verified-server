namespace Autoprize

structure PTls13RecCtHide9Pipe where
  sent : Nat
  pending : Nat

def PTls13RecCtHide9Flush (p : PTls13RecCtHide9Pipe) (k : Nat) : PTls13RecCtHide9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13RecCtHide9Pipe, ∀ k : Nat,
    (PTls13RecCtHide9Flush p k).sent + (PTls13RecCtHide9Flush p k).pending = p.sent + p.pending

end Autoprize
