namespace Autoprize

structure PDnssecKskZskRoll9Pipe where
  reqs : Nat
  resps : Nat

def PDnssecKskZskRoll9EmitResp (p : PDnssecKskZskRoll9Pipe) : Option PDnssecKskZskRoll9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnssecKskZskRoll9Pipe, p.resps ≤ p.reqs →
    PDnssecKskZskRoll9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
