namespace Autoprize

structure PTls13AlertFlood9Pipe where
  sent : Nat
  pending : Nat

def PTls13AlertFlood9Flush (p : PTls13AlertFlood9Pipe) (k : Nat) : PTls13AlertFlood9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13AlertFlood9Pipe, ∀ k : Nat,
    (PTls13AlertFlood9Flush p k).sent + (PTls13AlertFlood9Flush p k).pending = p.sent + p.pending

end Autoprize
