namespace Autoprize

structure PDnssecRrsigWindow9Pipe where
  reqs : Nat
  resps : Nat

def PDnssecRrsigWindow9EmitResp (p : PDnssecRrsigWindow9Pipe) : Option PDnssecRrsigWindow9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnssecRrsigWindow9Pipe, p.resps ≤ p.reqs →
    PDnssecRrsigWindow9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
