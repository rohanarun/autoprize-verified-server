namespace Autoprize

def PPaxosQuorumInter6Join (a b : Nat) : Nat := max a b

def Statement : Prop :=
  ∀ a b : Nat, PPaxosQuorumInter6Join a b = PPaxosQuorumInter6Join b a

end Autoprize
