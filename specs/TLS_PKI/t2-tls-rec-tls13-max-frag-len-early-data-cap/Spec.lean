namespace Autoprize

def PTls13MaxFragLen6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 2048 then used + chunk else used

def PTls13MaxFragLen6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13MaxFragLen6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 2048 →
    PTls13MaxFragLen6FoldEarly used chunks ≤ 2048

end Autoprize
