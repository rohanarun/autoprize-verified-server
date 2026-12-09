namespace Autoprize

def PTls130rttStrike6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 4096 then used + chunk else used

def PTls130rttStrike6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls130rttStrike6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 4096 →
    PTls130rttStrike6FoldEarly used chunks ≤ 4096

end Autoprize
