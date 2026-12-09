namespace Autoprize

def PPaxosP2bValue2Advance (cur cand : Nat) : Nat := max cur cand

def PPaxosP2bValue2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PPaxosP2bValue2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PPaxosP2bValue2Run cur cands

end Autoprize
