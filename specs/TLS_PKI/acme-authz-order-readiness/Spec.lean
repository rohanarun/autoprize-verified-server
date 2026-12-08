namespace Autoprize

inductive AuthzStatus where
  | pending
  | valid
  | invalid
  | deactivated
  | revoked
  deriving DecidableEq, Repr

structure Authz where
  status : AuthzStatus
  expires : Nat
  deriving DecidableEq, Repr

def authzOk (now : Nat) (a : Authz) : Bool :=
  (a.status == AuthzStatus.valid) && decide (now < a.expires)

def orderReady (now : Nat) (authzs : List Authz) : Bool :=
  authzs.all (authzOk now)

def Statement : Prop :=
  (∀ (now : Nat) (as : List Authz),
    orderReady now as = true ↔ ∀ a, a ∈ as → a.status = AuthzStatus.valid ∧ now < a.expires) ∧
  (∀ (t1 t2 : Nat) (as : List Authz),
    t1 <= t2 → orderReady t2 as = true → orderReady t1 as = true)

end Autoprize
