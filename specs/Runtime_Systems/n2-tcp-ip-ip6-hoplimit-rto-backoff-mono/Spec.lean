namespace Autoprize

def PIp6Hoplimit5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PIp6Hoplimit5Backoff cur cap ∧ PIp6Hoplimit5Backoff cur cap ≤ cap

end Autoprize
