namespace Autoprize

structure PDoqRfc9250Stream9Pipe where
  reqs : Nat
  resps : Nat

def PDoqRfc9250Stream9EmitResp (p : PDoqRfc9250Stream9Pipe) : Option PDoqRfc9250Stream9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDoqRfc9250Stream9Pipe, p.resps ≤ p.reqs →
    PDoqRfc9250Stream9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
