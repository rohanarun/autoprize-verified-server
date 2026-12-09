namespace Autoprize

structure PTls130rttStrike9Pipe where
  sent : Nat
  pending : Nat

def PTls130rttStrike9Flush (p : PTls130rttStrike9Pipe) (k : Nat) : PTls130rttStrike9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls130rttStrike9Pipe, ∀ k : Nat,
    (PTls130rttStrike9Flush p k).sent + (PTls130rttStrike9Flush p k).pending = p.sent + p.pending

end Autoprize
