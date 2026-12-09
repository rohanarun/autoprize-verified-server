namespace Autoprize

structure PHttp11ObsFold9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11ObsFold9EmitResp (p : PHttp11ObsFold9Pipe) : Option PHttp11ObsFold9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11ObsFold9Pipe, p.resps ≤ p.reqs →
    PHttp11ObsFold9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
