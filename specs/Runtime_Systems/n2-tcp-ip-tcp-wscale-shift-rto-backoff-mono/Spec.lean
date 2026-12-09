namespace Autoprize

def PTcpWscaleShift5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpWscaleShift5Backoff cur cap ∧ PTcpWscaleShift5Backoff cur cap ≤ cap

end Autoprize
