namespace Autoprize

structure PDnssecAdBit9Pipe where
  reqs : Nat
  resps : Nat

def PDnssecAdBit9EmitResp (p : PDnssecAdBit9Pipe) : Option PDnssecAdBit9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnssecAdBit9Pipe, p.resps ≤ p.reqs →
    PDnssecAdBit9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
