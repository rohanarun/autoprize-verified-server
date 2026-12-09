namespace Autoprize

structure PHttp11ChunkHex9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11ChunkHex9EmitResp (p : PHttp11ChunkHex9Pipe) : Option PHttp11ChunkHex9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11ChunkHex9Pipe, p.resps ≤ p.reqs →
    PHttp11ChunkHex9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
