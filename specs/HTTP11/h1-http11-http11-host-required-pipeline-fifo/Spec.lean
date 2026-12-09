namespace Autoprize

structure PHttp11HostRequired9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11HostRequired9EmitResp (p : PHttp11HostRequired9Pipe) : Option PHttp11HostRequired9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11HostRequired9Pipe, p.resps ≤ p.reqs →
    PHttp11HostRequired9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
