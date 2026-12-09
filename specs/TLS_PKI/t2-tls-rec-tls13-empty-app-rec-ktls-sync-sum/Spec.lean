namespace Autoprize

structure PTls13EmptyAppRec9Pipe where
  sent : Nat
  pending : Nat

def PTls13EmptyAppRec9Flush (p : PTls13EmptyAppRec9Pipe) (k : Nat) : PTls13EmptyAppRec9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13EmptyAppRec9Pipe, ∀ k : Nat,
    (PTls13EmptyAppRec9Flush p k).sent + (PTls13EmptyAppRec9Flush p k).pending = p.sent + p.pending

end Autoprize
