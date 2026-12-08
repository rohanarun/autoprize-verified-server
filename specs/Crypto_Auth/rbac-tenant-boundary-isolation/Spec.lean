namespace Autoprize

structure Principal where
  tenantId     : Nat
  isSuperAdmin : Bool
  perms        : List Nat

structure Resource where
  ownerTenant : Nat
  reqPerm     : Nat

def canAccess (p : Principal) (r : Resource) : Bool :=
  (p.isSuperAdmin || decide (p.tenantId = r.ownerTenant)) &&
  p.perms.contains r.reqPerm

def Statement : Prop :=
  ∀ (p : Principal) (r : Resource),
    canAccess p r = true ->
    p.isSuperAdmin = false ->
    p.tenantId = r.ownerTenant ∧ r.reqPerm ∈ p.perms

end Autoprize
