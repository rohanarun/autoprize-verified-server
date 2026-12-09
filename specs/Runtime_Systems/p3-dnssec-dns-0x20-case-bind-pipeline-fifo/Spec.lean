namespace Autoprize

structure PDns0x20CaseBind9Pipe where
  reqs : Nat
  resps : Nat

def PDns0x20CaseBind9EmitResp (p : PDns0x20CaseBind9Pipe) : Option PDns0x20CaseBind9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDns0x20CaseBind9Pipe, p.resps ≤ p.reqs →
    PDns0x20CaseBind9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
