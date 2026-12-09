namespace Autoprize

def PLbLeastReq2Refill (tokens added : Nat) : Nat := min (tokens + added) 512

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 512 →
    t ≤ PLbLeastReq2Refill t a ∧ PLbLeastReq2Refill t a ≤ 512

end Autoprize
