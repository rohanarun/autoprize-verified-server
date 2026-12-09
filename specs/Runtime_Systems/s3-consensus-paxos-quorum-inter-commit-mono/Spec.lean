namespace Autoprize

def PPaxosQuorumInter2Advance (cur cand : Nat) : Nat := max cur cand

def PPaxosQuorumInter2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PPaxosQuorumInter2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PPaxosQuorumInter2Run cur cands

end Autoprize
