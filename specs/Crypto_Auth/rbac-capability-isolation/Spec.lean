namespace Autoprize

structure Cap where
  capId    : Nat
  tenant   : Nat
  rootId   : Nat
  perms    : Nat -> Bool   -- permission bitmask / predicate

structure State where
  caps       : Nat -> Option Cap
  revoked    : Nat -> Bool
  resTenant  : Nat -> Nat   -- resourceId -> owning tenantId
  authorized : List (Nat × Nat × Nat)  -- (capId, resId, perm)

def initState (resTenant : Nat -> Nat) : State :=
  { caps := fun _ => none
    revoked := fun _ => false
    resTenant := resTenant
    authorized := [] }

def subsetPerms (sub sup : Nat -> Bool) : Prop :=
  ∀ p, sub p = true -> sup p = true

inductive Step : State -> State -> Prop where
  | mintRoot (s : State) (cid tenant : Nat) (perms : Nat -> Bool)
      (hFresh : s.caps cid = none)
      (hNotRev : s.revoked cid = false) :
      Step s
        { s with caps := fun i => if i = cid then some { capId := cid, tenant := tenant, rootId := cid, perms := perms } else s.caps i }
  | delegate (s : State) (parent : Cap) (newId : Nat) (childPerms : Nat -> Bool)
      (hParent : s.caps parent.capId = some parent)
      (hActive : s.revoked parent.capId = false)
      (hRootActive : s.revoked parent.rootId = false)
      (hFresh : s.caps newId = none)
      (hNotRev : s.revoked newId = false)
      (hAtten : subsetPerms childPerms parent.perms) :
      Step s
        { s with caps := fun i => if i = newId then some { capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } else s.caps i }
  | revoke (s : State) (cid : Nat) :
      Step s { s with revoked := fun i => if i = cid then true else s.revoked i }
  | access (s : State) (c : Cap) (resId perm : Nat)
      (hCap : s.caps c.capId = some c)
      (hNotRev : s.revoked c.capId = false)
      (hRootNotRev : s.revoked c.rootId = false)
      (hSameTenant : c.tenant = s.resTenant resId)
      (hPerm : c.perms perm = true) :
      Step s { s with authorized := (c.capId, resId, perm) :: s.authorized }

inductive Reachable (resTenant : Nat -> Nat) : State -> Prop where
  | init : Reachable resTenant (initState resTenant)
  | step {s s' : State} : Reachable resTenant s -> Step s s' -> Reachable resTenant s'

/-- Multi-Tenant Capability Isolation & Attenuation Theorem:
    (1) Every capability has a root capability in the same tenant whose permissions are a superset of its own;
    (2) Every authorized access (cid, resId, perm) belongs to the resource's owning tenant and was granted by its root capability. -/
def Statement : Prop :=
  ∀ (resTenant : Nat -> Nat) (s : State), Reachable resTenant s ->
    (∀ cid c, s.caps cid = some c ->
      ∃ root, s.caps c.rootId = some root ∧ root.tenant = c.tenant ∧ subsetPerms c.perms root.perms) ∧
    (∀ cid resId perm, (cid, resId, perm) ∈ s.authorized ->
      ∃ c root, s.caps cid = some c ∧ s.caps c.rootId = some root ∧
        root.tenant = resTenant resId ∧ root.perms perm = true)

end Autoprize
