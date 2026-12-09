namespace Autoprize

structure PTls13RecPad9Pipe where
  sent : Nat
  pending : Nat

def PTls13RecPad9Flush (p : PTls13RecPad9Pipe) (k : Nat) : PTls13RecPad9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13RecPad9Pipe, ∀ k : Nat,
    (PTls13RecPad9Flush p k).sent + (PTls13RecPad9Flush p k).pending = p.sent + p.pending

end Autoprize
