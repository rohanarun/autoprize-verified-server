namespace Autoprize

def POcspStapleFresh2Advance (cur cand : Nat) : Nat := max cur cand

def POcspStapleFresh2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl POcspStapleFresh2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ POcspStapleFresh2Run cur cands

end Autoprize
