namespace Autoprize

def PRaftPrevoteTerm2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftPrevoteTerm2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftPrevoteTerm2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftPrevoteTerm2Run cur cands

end Autoprize
