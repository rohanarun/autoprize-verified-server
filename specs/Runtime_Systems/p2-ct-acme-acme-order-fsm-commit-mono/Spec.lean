namespace Autoprize

def PAcmeOrderFsm2Advance (cur cand : Nat) : Nat := max cur cand

def PAcmeOrderFsm2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PAcmeOrderFsm2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PAcmeOrderFsm2Run cur cands

end Autoprize
