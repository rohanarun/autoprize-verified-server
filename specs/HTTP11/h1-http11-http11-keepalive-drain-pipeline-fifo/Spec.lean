namespace Autoprize

structure PHttp11KeepaliveDrain9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11KeepaliveDrain9EmitResp (p : PHttp11KeepaliveDrain9Pipe) : Option PHttp11KeepaliveDrain9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11KeepaliveDrain9Pipe, p.resps ≤ p.reqs →
    PHttp11KeepaliveDrain9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
