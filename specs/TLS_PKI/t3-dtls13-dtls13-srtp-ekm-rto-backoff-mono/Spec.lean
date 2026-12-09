namespace Autoprize

def PDtls13SrtpEkm5Backoff (cur cap : Nat) : Nat := min (cur * 2) cap

def Statement : Prop :=
  ∀ cur cap : Nat, cur ≤ cap →
    cur ≤ PDtls13SrtpEkm5Backoff cur cap ∧ PDtls13SrtpEkm5Backoff cur cap ≤ cap

end Autoprize
