namespace Autoprize

def PTls13KtlsTxOffload6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 16384 then used + chunk else used

def PTls13KtlsTxOffload6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13KtlsTxOffload6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 16384 →
    PTls13KtlsTxOffload6FoldEarly used chunks ≤ 16384

end Autoprize
