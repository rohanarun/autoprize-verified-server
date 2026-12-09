namespace Autoprize

structure PHttp11UpgradeH2c9Pipe where
  reqs : Nat
  resps : Nat

def PHttp11UpgradeH2c9EmitResp (p : PHttp11UpgradeH2c9Pipe) : Option PHttp11UpgradeH2c9Pipe :=
  if p.resps < p.reqs then some { p with resps := p.resps + 1 } else none

def Statement : Prop :=
  ∀ p p' : PHttp11UpgradeH2c9Pipe, p.resps ≤ p.reqs →
    PHttp11UpgradeH2c9EmitResp p = some p' → p'.resps ≤ p'.reqs ∧ p.resps < p'.resps

end Autoprize
