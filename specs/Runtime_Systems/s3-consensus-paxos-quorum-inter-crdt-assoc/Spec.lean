namespace Autoprize

def PPaxosQuorumInter7Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b c : Nat,
    PPaxosQuorumInter7Join (PPaxosQuorumInter7Join a b) c = PPaxosQuorumInter7Join a (PPaxosQuorumInter7Join b c) ∧
    PPaxosQuorumInter7Join a a = a

end Autoprize
