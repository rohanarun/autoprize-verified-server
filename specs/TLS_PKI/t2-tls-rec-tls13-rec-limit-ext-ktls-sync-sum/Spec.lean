namespace Autoprize

structure PTls13RecLimitExt9Pipe where
  sent : Nat
  pending : Nat

def PTls13RecLimitExt9Flush (p : PTls13RecLimitExt9Pipe) (k : Nat) : PTls13RecLimitExt9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13RecLimitExt9Pipe, ∀ k : Nat,
    (PTls13RecLimitExt9Flush p k).sent + (PTls13RecLimitExt9Flush p k).pending = p.sent + p.pending

end Autoprize
