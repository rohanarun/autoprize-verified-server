namespace Autoprize

structure PHttp11HeadNobody9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11HeadNobody9EmitResp (p : PHttp11HeadNobody9Pipe) : Option PHttp11HeadNobody9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11HeadNobody9Pipe, p.resps ≤ p.reqs →
    PHttp11HeadNobody9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
