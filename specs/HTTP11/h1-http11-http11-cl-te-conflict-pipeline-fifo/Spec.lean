namespace Autoprize

structure PHttp11ClTeConflict9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11ClTeConflict9EmitResp (p : PHttp11ClTeConflict9Pipe) : Option PHttp11ClTeConflict9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11ClTeConflict9Pipe, p.resps ≤ p.reqs →
    PHttp11ClTeConflict9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
