namespace Autoprize

structure TenantCtx where
  tenantId : List Nat
  purpose : List Nat
  keyVersion : Nat
deriving DecidableEq

def encodeTenantInfo (c : TenantCtx) : List Nat :=
  c.keyVersion :: (c.tenantId.length :: c.tenantId) ++ (c.purpose.length :: c.purpose)

def Statement : Prop :=
  ∀ c1 c2 : TenantCtx,
    encodeTenantInfo c1 = encodeTenantInfo c2 →
    c1 = c2

end Autoprize