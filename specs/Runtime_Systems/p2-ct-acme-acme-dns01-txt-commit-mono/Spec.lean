namespace Autoprize

def PAcmeDns01Txt2Advance (cur cand : Nat) : Nat := max cur cand

def PAcmeDns01Txt2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PAcmeDns01Txt2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PAcmeDns01Txt2Run cur cands

end Autoprize
