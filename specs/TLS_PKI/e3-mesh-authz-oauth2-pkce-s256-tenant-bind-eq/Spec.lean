namespace Autoprize

def POauth2PkceS2569TenantOk (caller owner : Nat) (isAllow : Bool) : Bool :=
  decide (caller = owner) && isAllow

def Statement : Prop :=
  ∀ c o : Nat, ∀ a : Bool, c ≠ o → POauth2PkceS2569TenantOk c o a = false

end Autoprize
