namespace Autoprize

def PHotstuffQcChain1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PHotstuffQcChain1UpdateTerm (PHotstuffQcChain1UpdateTerm c r1) r2 ∧
    r1 ≤ PHotstuffQcChain1UpdateTerm (PHotstuffQcChain1UpdateTerm c r1) r2

end Autoprize
