namespace Autoprize

structure PTls13RecFrag9Pipe where
  sent : Nat
  pending : Nat

def PTls13RecFrag9Flush (p : PTls13RecFrag9Pipe) (k : Nat) : PTls13RecFrag9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13RecFrag9Pipe, ∀ k : Nat,
    (PTls13RecFrag9Flush p k).sent + (PTls13RecFrag9Flush p k).pending = p.sent + p.pending

end Autoprize
