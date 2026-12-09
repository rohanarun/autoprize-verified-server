namespace Autoprize

structure PHttp11MethodToken9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11MethodToken9EmitResp (p : PHttp11MethodToken9Pipe) : Option PHttp11MethodToken9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11MethodToken9Pipe, p.resps ≤ p.reqs →
    PHttp11MethodToken9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
