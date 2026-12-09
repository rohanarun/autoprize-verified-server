namespace Autoprize

def PTls13RecSeqno6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 65536 then used + chunk else used

def PTls13RecSeqno6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13RecSeqno6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 65536 →
    PTls13RecSeqno6FoldEarly used chunks ≤ 65536

end Autoprize
