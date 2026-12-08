namespace Autoprize

inductive Scheme where
  | http | https
  deriving DecidableEq

structure HstsEntry where
  host   : Nat
  expiry : Nat
  deriving DecidableEq

def hasActiveHsts (now host : Nat) (cache : List HstsEntry) : Bool :=
  cache.any (fun e => e.host == host && decide (now < e.expiry))

def resolveScheme (now host : Nat) (cache : List HstsEntry) (reqScheme : Scheme) : Scheme :=
  if hasActiveHsts now host cache then .https else reqScheme

def Statement : Prop :=
  (∀ now host cache reqScheme e,
    e ∈ cache -> e.host = host -> now < e.expiry ->
    resolveScheme now host cache reqScheme = .https) ∧
  (∀ now host cache,
    resolveScheme now host cache .https = .https)

end Autoprize
