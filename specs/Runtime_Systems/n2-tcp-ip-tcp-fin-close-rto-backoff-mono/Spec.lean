namespace Autoprize

def PTcpFinClose5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpFinClose5Backoff cur cap ∧ PTcpFinClose5Backoff cur cap ≤ cap

end Autoprize
