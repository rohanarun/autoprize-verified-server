namespace Autoprize

structure PTls130rttMaxEarly9Pipe where
  sent : Nat
  pending : Nat

def PTls130rttMaxEarly9Flush (p : PTls130rttMaxEarly9Pipe) (k : Nat) : PTls130rttMaxEarly9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls130rttMaxEarly9Pipe, ∀ k : Nat,
    (PTls130rttMaxEarly9Flush p k).sent + (PTls130rttMaxEarly9Flush p k).pending = p.sent + p.pending

end Autoprize
