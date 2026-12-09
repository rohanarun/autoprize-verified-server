namespace Autoprize

structure PDaneTlsa2019Pipe where
  reqs : Nat
  resps : Nat

def PDaneTlsa2019EmitResp (p : PDaneTlsa2019Pipe) : Option PDaneTlsa2019Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDaneTlsa2019Pipe, p.resps ≤ p.reqs →
    PDaneTlsa2019EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
