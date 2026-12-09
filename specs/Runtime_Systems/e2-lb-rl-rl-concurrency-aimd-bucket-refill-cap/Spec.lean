namespace Autoprize

def PRlConcurrencyAimd2Refill (tokens added : Nat) : Nat := min (tokens + added) 512

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 512 →
    t ≤ PRlConcurrencyAimd2Refill t a ∧ PRlConcurrencyAimd2Refill t a ≤ 512

end Autoprize
