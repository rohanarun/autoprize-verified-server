namespace Autoprize

def PArpCacheTtl5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PArpCacheTtl5Backoff cur cap ∧ PArpCacheTtl5Backoff cur cap ≤ cap

end Autoprize
