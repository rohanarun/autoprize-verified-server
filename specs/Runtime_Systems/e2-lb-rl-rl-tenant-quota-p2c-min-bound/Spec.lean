namespace Autoprize

def PRlTenantQuota7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlTenantQuota7Pick l1 l2 ≤ l1 ∧ PRlTenantQuota7Pick l1 l2 ≤ l2 ∧
    (PRlTenantQuota7Pick l1 l2 = l1 ∨ PRlTenantQuota7Pick l1 l2 = l2)

end Autoprize
