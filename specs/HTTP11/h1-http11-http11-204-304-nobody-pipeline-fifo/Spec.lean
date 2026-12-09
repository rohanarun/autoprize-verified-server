namespace Autoprize

structure PHttp11204304Nobody9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11204304Nobody9EmitResp (p : PHttp11204304Nobody9Pipe) : Option PHttp11204304Nobody9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11204304Nobody9Pipe, p.resps ≤ p.reqs →
    PHttp11204304Nobody9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
