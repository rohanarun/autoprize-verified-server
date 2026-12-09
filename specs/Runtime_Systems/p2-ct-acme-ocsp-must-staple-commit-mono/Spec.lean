namespace Autoprize

def POcspMustStaple2Advance (cur cand : Nat) : Nat := max cur cand

def POcspMustStaple2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl POcspMustStaple2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ POcspMustStaple2Run cur cands

end Autoprize
