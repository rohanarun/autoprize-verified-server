namespace Autoprize

def PCaaCriticalFlag2Advance (cur cand : Nat) : Nat := max cur cand

def PCaaCriticalFlag2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCaaCriticalFlag2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCaaCriticalFlag2Run cur cands

end Autoprize
