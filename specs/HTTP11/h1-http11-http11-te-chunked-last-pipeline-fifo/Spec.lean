namespace Autoprize

structure PHttp11TeChunkedLast9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11TeChunkedLast9EmitResp (p : PHttp11TeChunkedLast9Pipe) : Option PHttp11TeChunkedLast9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11TeChunkedLast9Pipe, p.resps ≤ p.reqs →
    PHttp11TeChunkedLast9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
