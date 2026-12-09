namespace Autoprize

def PTls130rttBloom6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 8192 then used + chunk else used

def PTls130rttBloom6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls130rttBloom6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 8192 →
    PTls130rttBloom6FoldEarly used chunks ≤ 8192

end Autoprize
