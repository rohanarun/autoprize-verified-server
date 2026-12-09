namespace Autoprize

structure PHttp11TrailerAllow9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11TrailerAllow9EmitResp (p : PHttp11TrailerAllow9Pipe) : Option PHttp11TrailerAllow9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11TrailerAllow9Pipe, p.resps ≤ p.reqs →
    PHttp11TrailerAllow9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
