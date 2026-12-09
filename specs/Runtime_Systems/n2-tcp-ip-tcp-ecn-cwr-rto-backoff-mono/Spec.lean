namespace Autoprize

def PTcpEcnCwr5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpEcnCwr5Backoff cur cap ∧ PTcpEcnCwr5Backoff cur cap ≤ cap

end Autoprize
