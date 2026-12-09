namespace Autoprize

def PTls13RekeyAeadLim6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 32768 then used + chunk else used

def PTls13RekeyAeadLim6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13RekeyAeadLim6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 32768 →
    PTls13RekeyAeadLim6FoldEarly used chunks ≤ 32768

end Autoprize
