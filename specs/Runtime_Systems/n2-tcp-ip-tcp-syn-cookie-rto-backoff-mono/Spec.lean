namespace Autoprize

def PTcpSynCookie5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpSynCookie5Backoff cur cap ∧ PTcpSynCookie5Backoff cur cap ≤ cap

end Autoprize
