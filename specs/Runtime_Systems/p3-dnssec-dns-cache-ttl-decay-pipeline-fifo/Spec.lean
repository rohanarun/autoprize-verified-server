namespace Autoprize

structure PDnsCacheTtlDecay9Pipe where
  reqs : Nat
  resps : Nat

def PDnsCacheTtlDecay9EmitResp (p : PDnsCacheTtlDecay9Pipe) : Option PDnsCacheTtlDecay9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsCacheTtlDecay9Pipe, p.resps ≤ p.reqs →
    PDnsCacheTtlDecay9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
