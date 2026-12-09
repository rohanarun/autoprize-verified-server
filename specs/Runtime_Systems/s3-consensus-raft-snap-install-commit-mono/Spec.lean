namespace Autoprize

def PRaftSnapInstall2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftSnapInstall2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftSnapInstall2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftSnapInstall2Run cur cands

end Autoprize
