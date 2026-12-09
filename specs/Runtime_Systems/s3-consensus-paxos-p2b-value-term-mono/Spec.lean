namespace Autoprize

def PPaxosP2bValue1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PPaxosP2bValue1UpdateTerm (PPaxosP2bValue1UpdateTerm c r1) r2 ∧
    r1 ≤ PPaxosP2bValue1UpdateTerm (PPaxosP2bValue1UpdateTerm c r1) r2

end Autoprize
