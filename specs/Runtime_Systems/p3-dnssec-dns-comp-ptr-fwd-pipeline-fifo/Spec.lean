namespace Autoprize

structure PDnsCompPtrFwd9Pipe where
  reqs : Nat
  resps : Nat

def PDnsCompPtrFwd9EmitResp (p : PDnsCompPtrFwd9Pipe) : Option PDnsCompPtrFwd9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsCompPtrFwd9Pipe, p.resps ≤ p.reqs →
    PDnsCompPtrFwd9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
