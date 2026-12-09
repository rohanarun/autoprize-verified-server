namespace Autoprize

structure PHttp11HeaderSpace9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11HeaderSpace9EmitResp (p : PHttp11HeaderSpace9Pipe) : Option PHttp11HeaderSpace9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11HeaderSpace9Pipe, p.resps ≤ p.reqs →
    PHttp11HeaderSpace9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
