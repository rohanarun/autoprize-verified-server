namespace Autoprize

structure PHttp11BareLf9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11BareLf9EmitResp (p : PHttp11BareLf9Pipe) : Option PHttp11BareLf9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11BareLf9Pipe, p.resps ≤ p.reqs →
    PHttp11BareLf9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
