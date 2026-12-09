namespace Autoprize

structure PDnsEdns0Udp9Pipe where
  reqs : Nat
  resps : Nat

def PDnsEdns0Udp9EmitResp (p : PDnsEdns0Udp9Pipe) : Option PDnsEdns0Udp9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PDnsEdns0Udp9Pipe, p.resps ≤ p.reqs →
    PDnsEdns0Udp9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
