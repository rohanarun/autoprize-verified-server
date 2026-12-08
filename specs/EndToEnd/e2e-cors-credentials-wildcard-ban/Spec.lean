namespace Autoprize

inductive Acao where
  | none | wildcard | exact (origin : Nat)
  deriving DecidableEq

structure CorsResp where
  acao       : Acao
  allowCreds : Bool
  deriving DecidableEq

def buildCors (allowlist : List Nat) (reqOrigin : Nat) (wantCreds : Bool) : CorsResp :=
  if allowlist.contains reqOrigin then
    { acao := .exact reqOrigin, allowCreds := wantCreds }
  else if !wantCreds then
    { acao := .wildcard, allowCreds := false }
  else
    { acao := .none, allowCreds := false }

def Statement : Prop :=
  ∀ allowlist orig creds,
    let r := buildCors allowlist orig creds
    (r.allowCreds = true -> r.acao ≠ .wildcard ∧ r.acao = .exact orig ∧ orig ∈ allowlist) ∧
    (r.acao = .wildcard -> r.allowCreds = false)

end Autoprize
