namespace Autoprize

def PE2eAuditChainEnd3Rem (budget h1 h2 h3 : Nat) : Nat := budget - h1 - h2 - h3

def Statement : Prop :=
  ∀ b h1 h2 h3 : Nat, PE2eAuditChainEnd3Rem b h1 h2 h3 ≤ b

end Autoprize
