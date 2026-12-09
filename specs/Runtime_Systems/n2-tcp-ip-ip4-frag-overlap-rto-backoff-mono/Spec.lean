namespace Autoprize

def PIp4FragOverlap5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PIp4FragOverlap5Backoff cur cap ∧ PIp4FragOverlap5Backoff cur cap ≤ cap

end Autoprize
