namespace Autoprize

def PRbacDefaultDeny9TenantOk (caller owner : Nat) (isAllow : Bool) : Bool :=
  decide (caller = owner) && isAllow

def Statement : Prop :=
  ∀ c o : Nat, ∀ a : Bool, c ≠ o → PRbacDefaultDeny9TenantOk c o a = false

end Autoprize
