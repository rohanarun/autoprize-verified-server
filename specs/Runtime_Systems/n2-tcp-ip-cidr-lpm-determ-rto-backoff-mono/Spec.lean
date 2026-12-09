namespace Autoprize

def PCidrLpmDeterm5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PCidrLpmDeterm5Backoff cur cap ∧ PCidrLpmDeterm5Backoff cur cap ≤ cap

end Autoprize
