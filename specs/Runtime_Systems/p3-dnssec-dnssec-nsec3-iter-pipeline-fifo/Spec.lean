namespace Autoprize

structure PDnssecNsec3Iter9Pipe where
  reqs : Nat
  resps : Nat

def PDnssecNsec3Iter9EmitResp (p : PDnssecNsec3Iter9Pipe) : Option PDnssecNsec3Iter9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnssecNsec3Iter9Pipe, p.resps ≤ p.reqs →
    PDnssecNsec3Iter9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
