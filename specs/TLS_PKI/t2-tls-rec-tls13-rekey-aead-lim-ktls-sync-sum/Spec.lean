namespace Autoprize

structure PTls13RekeyAeadLim9Pipe where
  sent : Nat
  pending : Nat

def PTls13RekeyAeadLim9Flush (p : PTls13RekeyAeadLim9Pipe) (k : Nat) : PTls13RekeyAeadLim9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13RekeyAeadLim9Pipe, ∀ k : Nat,
    (PTls13RekeyAeadLim9Flush p k).sent + (PTls13RekeyAeadLim9Flush p k).pending = p.sent + p.pending

end Autoprize
