namespace Autoprize

structure PHttp11HeaderCap9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11HeaderCap9EmitResp (p : PHttp11HeaderCap9Pipe) : Option PHttp11HeaderCap9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11HeaderCap9Pipe, p.resps ≤ p.reqs →
    PHttp11HeaderCap9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
