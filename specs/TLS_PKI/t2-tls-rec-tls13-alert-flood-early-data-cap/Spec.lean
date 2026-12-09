namespace Autoprize

def PTls13AlertFlood6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 64 then used + chunk else used

def PTls13AlertFlood6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13AlertFlood6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 64 →
    PTls13AlertFlood6FoldEarly used chunks ≤ 64

end Autoprize
