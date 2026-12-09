namespace Autoprize

structure PDaneTlsa3119Pipe where
  reqs : Nat
  resps : Nat

def PDaneTlsa3119EmitResp (p : PDaneTlsa3119Pipe) : Option PDaneTlsa3119Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDaneTlsa3119Pipe, p.resps ≤ p.reqs →
    PDaneTlsa3119EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
