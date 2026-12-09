namespace Autoprize

structure PDnsBailiwickCheck9Pipe where
  reqs : Nat
  resps : Nat

def PDnsBailiwickCheck9EmitResp (p : PDnsBailiwickCheck9Pipe) : Option PDnsBailiwickCheck9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsBailiwickCheck9Pipe, p.resps ≤ p.reqs →
    PDnsBailiwickCheck9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
