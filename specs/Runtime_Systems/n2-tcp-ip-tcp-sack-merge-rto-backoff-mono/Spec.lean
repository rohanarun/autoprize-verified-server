namespace Autoprize

def PTcpSackMerge5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpSackMerge5Backoff cur cap ∧ PTcpSackMerge5Backoff cur cap ≤ cap

end Autoprize
