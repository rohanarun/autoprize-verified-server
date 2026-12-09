namespace Autoprize

def PRlTenantQuota2Refill (tokens added : Nat) : Nat := min (tokens + added) 1000

def Statement : Prop :=
  ∀ t a : Nat, t ≤ 1000 →
    t ≤ PRlTenantQuota2Refill t a ∧ PRlTenantQuota2Refill t a ≤ 1000

end Autoprize
