namespace Autoprize

def PRlTokenBucket2Refill (tokens added : Nat) : Nat := min (tokens + added) 1000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1000 →
    t ≤ PRlTokenBucket2Refill t a ∧ PRlTokenBucket2Refill t a ≤ 1000

end Autoprize
