namespace Autoprize

structure PTls13KtlsRxOffload9Pipe where
  sent : Nat
  pending : Nat

def PTls13KtlsRxOffload9Flush (p : PTls13KtlsRxOffload9Pipe) (k : Nat) : PTls13KtlsRxOffload9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13KtlsRxOffload9Pipe, ∀ k : Nat,
    (PTls13KtlsRxOffload9Flush p k).sent + (PTls13KtlsRxOffload9Flush p k).pending = p.sent + p.pending

end Autoprize
