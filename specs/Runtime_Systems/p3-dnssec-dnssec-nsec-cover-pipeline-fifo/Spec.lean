namespace Autoprize

structure PDnssecNsecCover9Pipe where
  reqs : Nat
  resps : Nat

def PDnssecNsecCover9EmitResp (p : PDnssecNsecCover9Pipe) : Option PDnssecNsecCover9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnssecNsecCover9Pipe, p.resps ≤ p.reqs →
    PDnssecNsecCover9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
