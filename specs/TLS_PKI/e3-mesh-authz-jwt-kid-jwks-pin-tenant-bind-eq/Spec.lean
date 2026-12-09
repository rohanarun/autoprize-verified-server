namespace Autoprize

def PJwtKidJwksPin9TenantOk (caller owner : Nat) (isAllow : Bool) : Bool :=
  decide (caller = owner) && isAllow

def Statement : Prop :=
  ∀ c o : Nat, ∀ a : Bool, c ≠ o → PJwtKidJwksPin9TenantOk c o a = false

end Autoprize
