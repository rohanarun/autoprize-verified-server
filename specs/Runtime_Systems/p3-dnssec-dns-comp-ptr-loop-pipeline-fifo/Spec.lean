namespace Autoprize

structure PDnsCompPtrLoop9Pipe where
  reqs : Nat
  resps : Nat

def PDnsCompPtrLoop9EmitResp (p : PDnsCompPtrLoop9Pipe) : Option PDnsCompPtrLoop9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsCompPtrLoop9Pipe, p.resps ≤ p.reqs →
    PDnsCompPtrLoop9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
