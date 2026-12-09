namespace Autoprize

def PPbft3f1Quorum2Advance (cur cand : Nat) : Nat := max cur cand

def PPbft3f1Quorum2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PPbft3f1Quorum2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PPbft3f1Quorum2Run cur cands

end Autoprize
