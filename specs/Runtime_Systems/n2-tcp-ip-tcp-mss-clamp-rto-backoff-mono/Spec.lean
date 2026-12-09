namespace Autoprize

def PTcpMssClamp5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpMssClamp5Backoff cur cap ∧ PTcpMssClamp5Backoff cur cap ≤ cap

end Autoprize
