namespace Autoprize

def PTcpPawsTs5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpPawsTs5Backoff cur cap ∧ PTcpPawsTs5Backoff cur cap ≤ cap

end Autoprize
