namespace Autoprize

def PHlcCausality2Advance (cur cand : Nat) : Nat := max cur cand

def PHlcCausality2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PHlcCausality2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PHlcCausality2Run cur cands

end Autoprize
