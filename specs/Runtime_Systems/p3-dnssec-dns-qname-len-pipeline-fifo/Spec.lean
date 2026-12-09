namespace Autoprize

structure PDnsQnameLen9Pipe where
  reqs : Nat
  resps : Nat

def PDnsQnameLen9EmitResp (p : PDnsQnameLen9Pipe) : Option PDnsQnameLen9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsQnameLen9Pipe, p.resps ≤ p.reqs →
    PDnsQnameLen9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
