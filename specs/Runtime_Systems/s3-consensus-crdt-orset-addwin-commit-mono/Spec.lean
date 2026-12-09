namespace Autoprize

def PCrdtOrsetAddwin2Advance (cur cand : Nat) : Nat := max cur cand

def PCrdtOrsetAddwin2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PCrdtOrsetAddwin2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PCrdtOrsetAddwin2Run cur cands

end Autoprize
