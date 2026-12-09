namespace Autoprize

def PIcmpRateLimit5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PIcmpRateLimit5Backoff cur cap ∧ PIcmpRateLimit5Backoff cur cap ≤ cap

end Autoprize
