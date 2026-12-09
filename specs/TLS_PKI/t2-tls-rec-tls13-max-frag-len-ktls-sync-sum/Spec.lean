namespace Autoprize

structure PTls13MaxFragLen9Pipe where
  sent : Nat
  pending : Nat

def PTls13MaxFragLen9Flush (p : PTls13MaxFragLen9Pipe) (k : Nat) : PTls13MaxFragLen9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13MaxFragLen9Pipe, ∀ k : Nat,
    (PTls13MaxFragLen9Flush p k).sent + (PTls13MaxFragLen9Flush p k).pending = p.sent + p.pending

end Autoprize
