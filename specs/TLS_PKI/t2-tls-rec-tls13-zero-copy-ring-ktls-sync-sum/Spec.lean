namespace Autoprize

structure PTls13ZeroCopyRing9Pipe where
  sent : Nat
  pending : Nat

def PTls13ZeroCopyRing9Flush (p : PTls13ZeroCopyRing9Pipe) (k : Nat) : PTls13ZeroCopyRing9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13ZeroCopyRing9Pipe, ∀ k : Nat,
    (PTls13ZeroCopyRing9Flush p k).sent + (PTls13ZeroCopyRing9Flush p k).pending = p.sent + p.pending

end Autoprize
