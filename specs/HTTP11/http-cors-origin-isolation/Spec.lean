namespace Autoprize

inductive Acao where
  | none
  | wildcard
  | exact (origin : Nat)
  deriving DecidableEq

structure CorsResp where
  allowed     : Bool
  acao        : Acao
  credentials : Bool
  varyOrigin  : Bool
  deriving DecidableEq

/-- Server CORS policy evaluator. -/
def evalCors (allowlist : List Nat) (allowCreds : Bool) (reqOrigin : Option Nat) (withCreds : Bool) : CorsResp :=
  match reqOrigin with
  | none => { allowed := true, acao := .none, credentials := false, varyOrigin := false }
  | some orig =>
      if orig ∈ allowlist then
        { allowed := true, acao := .exact orig, credentials := allowCreds, varyOrigin := true }
      else if !allowCreds && !withCreds && allowlist.isEmpty then
        { allowed := true, acao := .wildcard, credentials := false, varyOrigin := false }
      else
        { allowed := false, acao := .none, credentials := false, varyOrigin := true }

/-- CORS Security Invariants:
    (1) Never combines wildcard '*' with credentials = true;
    (2) Whenever acao = exact orig, orig is strictly in allowlist and Vary: Origin is set;
    (3) Every allowed cross-origin credentialed request has its origin in allowlist. -/
def Statement : Prop :=
  ∀ (allowlist : List Nat) (allowCreds : Bool) (reqOrigin : Option Nat) (withCreds : Bool),
    let r := evalCors allowlist allowCreds reqOrigin withCreds
    ¬ (r.acao = .wildcard ∧ r.credentials = true) ∧
    (∀ o, r.acao = .exact o -> o ∈ allowlist ∧ r.varyOrigin = true) ∧
    (∀ o, reqOrigin = some o -> withCreds = true -> r.allowed = true -> o ∈ allowlist)

end Autoprize
