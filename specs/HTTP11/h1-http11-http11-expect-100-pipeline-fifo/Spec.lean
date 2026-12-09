namespace Autoprize

structure PHttp11Expect1009Pipe where
  reqs : Nat
  resps : Nat

def PHttp11Expect1009EmitResp (p : PHttp11Expect1009Pipe) : Option PHttp11Expect1009Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11Expect1009Pipe, p.resps ≤ p.reqs →
    PHttp11Expect1009EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
