namespace Autoprize

structure PHttp11PipelineOrder9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11PipelineOrder9EmitResp (p : PHttp11PipelineOrder9Pipe) : Option PHttp11PipelineOrder9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11PipelineOrder9Pipe, p.resps ≤ p.reqs →
    PHttp11PipelineOrder9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
