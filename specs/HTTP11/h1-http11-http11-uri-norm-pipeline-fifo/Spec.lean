namespace Autoprize

structure PHttp11UriNorm9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11UriNorm9EmitResp (p : PHttp11UriNorm9Pipe) : Option PHttp11UriNorm9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11UriNorm9Pipe, p.resps ≤ p.reqs →
    PHttp11UriNorm9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
