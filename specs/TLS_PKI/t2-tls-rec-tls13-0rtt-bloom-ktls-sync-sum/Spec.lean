namespace Autoprize

structure PTls130rttBloom9Pipe where
  sent : Nat
  pending : Nat

def PTls130rttBloom9Flush (p : PTls130rttBloom9Pipe) (k : Nat) : PTls130rttBloom9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls130rttBloom9Pipe, ∀ k : Nat,
    (PTls130rttBloom9Flush p k).sent + (PTls130rttBloom9Flush p k).pending = p.sent + p.pending

end Autoprize
