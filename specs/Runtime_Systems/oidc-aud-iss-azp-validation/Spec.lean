namespace Autoprize

structure IdTokenClaims where
  iss : Nat
  aud : List Nat
  azp : Option Nat
  deriving DecidableEq, Repr

def validateIdClaims (expectedIss clientId : Nat) (c : IdTokenClaims) : Bool :=
  (c.iss == expectedIss) &&
  decide (clientId ∈ c.aud) &&
  (if c.aud.length > 1 then c.azp == some clientId else true)

def Statement : Prop :=
  ∀ (expectedIss clientId : Nat) (c : IdTokenClaims),
    (validateIdClaims expectedIss clientId c = true ↔
      c.iss = expectedIss ∧ clientId ∈ c.aud ∧ (1 < c.aud.length → c.azp = some clientId)) ∧
    (c.iss ≠ expectedIss → validateIdClaims expectedIss clientId c = false) ∧
    (clientId ∉ c.aud → validateIdClaims expectedIss clientId c = false)

end Autoprize