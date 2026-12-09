namespace Autoprize

def PRaftCurrTermCom2Advance (cur cand : Nat) : Nat := max cur cand

def PRaftCurrTermCom2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PRaftCurrTermCom2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PRaftCurrTermCom2Run cur cands

end Autoprize
