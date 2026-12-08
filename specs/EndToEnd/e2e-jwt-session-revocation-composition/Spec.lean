namespace Autoprize

structure JwtToken where
  jti    : Nat
  iss    : Nat
  aud    : Nat
  exp    : Nat
  sigOk  : Bool
  deriving DecidableEq

structure AuthState where
  now        : Nat
  revoked    : List Nat
  dispatched : List (JwtToken × Nat) -- (token, dispatchTime)
  deriving DecidableEq

inductive Step (expIss expAud : Nat) : AuthState -> AuthState -> Prop where
  | tick (s : AuthState) (dt : Nat) :
      Step expIss expAud s { s with now := s.now + dt }
  | revoke (s : AuthState) (jti : Nat) :
      Step expIss expAud s { s with revoked := jti :: s.revoked }
  | authorize (s : AuthState) (tok : JwtToken) :
      tok.sigOk = true ->
      tok.iss = expIss ->
      tok.aud = expAud ->
      s.now < tok.exp ->
      tok.jti ∉ s.revoked ->
      Step expIss expAud s { s with dispatched := (tok, s.now) :: s.dispatched }

inductive Reachable (expIss expAud : Nat) : AuthState -> Prop where
  | base : Reachable expIss expAud { now := 0, revoked := [], dispatched := [] }
  | step {s s' : AuthState} : Reachable expIss expAud s -> Step expIss expAud s s' -> Reachable expIss expAud s'

def Statement : Prop :=
  ∀ expIss expAud s, Reachable expIss expAud s ->
    (∀ d ∈ s.dispatched,
      d.1.sigOk = true ∧ d.1.iss = expIss ∧ d.1.aud = expAud ∧ d.2 < d.1.exp ∧ d.2 ≤ s.now) ∧
    (∀ s' jti, Step expIss expAud s s' -> jti ∈ s.revoked -> jti ∈ s'.revoked)

end Autoprize
