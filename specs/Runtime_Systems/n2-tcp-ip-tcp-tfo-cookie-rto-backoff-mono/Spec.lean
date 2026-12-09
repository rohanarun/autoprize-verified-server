namespace Autoprize

def PTcpTfoCookie5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PTcpTfoCookie5Backoff cur cap ∧ PTcpTfoCookie5Backoff cur cap ≤ cap

end Autoprize
