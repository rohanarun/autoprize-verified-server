namespace Autoprize

def PTls130rttMaxEarly6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 16384 then used + chunk else used

def PTls130rttMaxEarly6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls130rttMaxEarly6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 16384 →
    PTls130rttMaxEarly6FoldEarly used chunks ≤ 16384

end Autoprize
