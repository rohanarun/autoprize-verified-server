namespace Autoprize

structure PHttp11HostAuthority9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11HostAuthority9EmitResp (p : PHttp11HostAuthority9Pipe) : Option PHttp11HostAuthority9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11HostAuthority9Pipe, p.resps ≤ p.reqs →
    PHttp11HostAuthority9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
