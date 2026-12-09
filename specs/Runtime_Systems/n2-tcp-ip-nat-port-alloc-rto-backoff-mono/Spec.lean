namespace Autoprize

def PNatPortAlloc5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PNatPortAlloc5Backoff cur cap ∧ PNatPortAlloc5Backoff cur cap ≤ cap

end Autoprize
