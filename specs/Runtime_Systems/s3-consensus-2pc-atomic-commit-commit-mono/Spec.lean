namespace Autoprize

def P2pcAtomicCommit2Advance (cur cand : Nat) : Nat := max cur cand

def P2pcAtomicCommit2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl P2pcAtomicCommit2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ P2pcAtomicCommit2Run cur cands

end Autoprize
