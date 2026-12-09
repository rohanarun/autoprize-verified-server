namespace Autoprize

def PPaxosQuorumInter1UpdateTerm (cur rpc : Nat) : Nat := max cur rpc

def Statement : Prop :=
  ∀ c r1 r2 : Nat,
    c ≤ PPaxosQuorumInter1UpdateTerm (PPaxosQuorumInter1UpdateTerm c r1) r2 ∧
    r1 ≤ PPaxosQuorumInter1UpdateTerm (PPaxosQuorumInter1UpdateTerm c r1) r2

end Autoprize
