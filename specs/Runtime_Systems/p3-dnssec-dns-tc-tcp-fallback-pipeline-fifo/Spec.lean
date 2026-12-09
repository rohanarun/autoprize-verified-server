namespace Autoprize

structure PDnsTcTcpFallback9Pipe where
  reqs : Nat
  resps : Nat

def PDnsTcTcpFallback9EmitResp (p : PDnsTcTcpFallback9Pipe) : Option PDnsTcTcpFallback9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsTcTcpFallback9Pipe, p.resps ≤ p.reqs →
    PDnsTcTcpFallback9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
