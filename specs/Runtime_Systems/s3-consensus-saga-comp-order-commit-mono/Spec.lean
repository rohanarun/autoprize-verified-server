namespace Autoprize

def PSagaCompOrder2Advance (cur cand : Nat) : Nat := max cur cand

def PSagaCompOrder2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PSagaCompOrder2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PSagaCompOrder2Run cur cands

end Autoprize
