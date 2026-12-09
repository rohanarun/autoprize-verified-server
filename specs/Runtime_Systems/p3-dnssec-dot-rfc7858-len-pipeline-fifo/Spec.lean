namespace Autoprize

structure PDotRfc7858Len9Pipe where
  reqs : Nat
  resps : Nat

def PDotRfc7858Len9EmitResp (p : PDotRfc7858Len9Pipe) : Option PDotRfc7858Len9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDotRfc7858Len9Pipe, p.resps ≤ p.reqs →
    PDotRfc7858Len9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
