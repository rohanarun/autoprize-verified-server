namespace Autoprize

def PX509ValidityWindow9TenantOk (caller owner : Nat) (isAllow : Bool) : Bool :=
  decide (caller = owner) && isAllow

def Statement : Prop :=
  ∀ c o : Nat, ∀ a : Bool, c ≠ o → PX509ValidityWindow9TenantOk c o a = false

end Autoprize
