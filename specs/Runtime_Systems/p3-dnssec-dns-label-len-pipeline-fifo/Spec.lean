namespace Autoprize

structure PDnsLabelLen9Pipe where
  reqs : Nat
  resps : Nat

def PDnsLabelLen9EmitResp (p : PDnsLabelLen9Pipe) : Option PDnsLabelLen9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsLabelLen9Pipe, p.resps ≤ p.reqs →
    PDnsLabelLen9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
