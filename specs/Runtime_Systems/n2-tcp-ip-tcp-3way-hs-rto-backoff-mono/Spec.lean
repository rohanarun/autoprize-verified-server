namespace Autoprize

def PTcp3wayHs5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcp3wayHs5Backoff cur cap ∧ PTcp3wayHs5Backoff cur cap ≤ cap

end Autoprize
