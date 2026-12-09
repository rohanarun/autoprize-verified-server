namespace Autoprize

def POauth2ScopeSub9TenantOk (caller owner : Nat) (isAllow : Bool) : Bool :=
  decide (caller = owner) && isAllow

def Statement : Prop :=
  ∀ c o : Nat, ∀ a : Bool, c ≠ o → POauth2ScopeSub9TenantOk c o a = false

end Autoprize
