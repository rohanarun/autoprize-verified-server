namespace Autoprize

def PEcmp5tupleHash5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PEcmp5tupleHash5Backoff cur cap ∧ PEcmp5tupleHash5Backoff cur cap ≤ cap

end Autoprize
