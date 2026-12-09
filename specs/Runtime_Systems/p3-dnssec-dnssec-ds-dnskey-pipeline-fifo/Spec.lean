namespace Autoprize

structure PDnssecDsDnskey9Pipe where
  reqs : Nat
  resps : Nat

def PDnssecDsDnskey9EmitResp (p : PDnssecDsDnskey9Pipe) : Option PDnssecDsDnskey9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnssecDsDnskey9Pipe, p.resps ≤ p.reqs →
    PDnssecDsDnskey9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
