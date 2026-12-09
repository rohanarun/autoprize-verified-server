namespace Autoprize

def PPaxosBallotMono2Advance (cur cand : Nat) : Nat := max cur cand

def PPaxosBallotMono2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PPaxosBallotMono2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PPaxosBallotMono2Run cur cands

end Autoprize
