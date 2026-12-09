namespace Autoprize

def PTls13EofCloseNotify6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 1024 then used + chunk else used

def PTls13EofCloseNotify6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13EofCloseNotify6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 1024 →
    PTls13EofCloseNotify6FoldEarly used chunks ≤ 1024

end Autoprize
