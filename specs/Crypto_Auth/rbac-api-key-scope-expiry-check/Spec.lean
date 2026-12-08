namespace Autoprize

structure ApiKey where
  keyId     : Nat
  revoked   : Bool
  expiresAt : Nat
  scopes    : List Nat

def authorizeKey (k : ApiKey) (now reqScope : Nat) : Bool :=
  !k.revoked && decide (now < k.expiresAt) && k.scopes.contains reqScope

def Statement : Prop :=
  ∀ (k : ApiKey) (now reqScope : Nat),
    authorizeKey k now reqScope = true ->
    k.revoked = false ∧ now < k.expiresAt ∧ reqScope ∈ k.scopes

end Autoprize
