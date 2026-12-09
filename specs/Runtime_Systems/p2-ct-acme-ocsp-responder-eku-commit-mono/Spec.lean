namespace Autoprize

def POcspResponderEku2Advance (cur cand : Nat) : Nat := max cur cand

def POcspResponderEku2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl POcspResponderEku2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ POcspResponderEku2Run cur cands

end Autoprize
