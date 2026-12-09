namespace Autoprize

structure PDohRfc8484Wire9Pipe where
  reqs : Nat
  resps : Nat

def PDohRfc8484Wire9EmitResp (p : PDohRfc8484Wire9Pipe) : Option PDohRfc8484Wire9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDohRfc8484Wire9Pipe, p.resps ≤ p.reqs →
    PDohRfc8484Wire9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
