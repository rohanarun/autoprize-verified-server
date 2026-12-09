namespace Autoprize

def PDtls13Replay1285Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PDtls13Replay1285Backoff cur cap ∧ PDtls13Replay1285Backoff cur cap ≤ cap

end Autoprize
