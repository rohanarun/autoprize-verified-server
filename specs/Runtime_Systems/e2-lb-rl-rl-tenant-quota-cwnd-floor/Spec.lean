namespace Autoprize

def PRlTenantQuota6OnLoss (cwnd : Nat) : Nat := max (cwnd / 2) 100

def Statement : Prop :=
  ∀ cwnd : Nat, 100 ≤ PRlTenantQuota6OnLoss cwnd

end Autoprize
