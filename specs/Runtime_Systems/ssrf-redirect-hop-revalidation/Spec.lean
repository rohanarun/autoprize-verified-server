namespace Autoprize

inductive UrlScheme where
  | http
  | https
  | fileScheme
  | gopher
  deriving DecidableEq, Repr

structure HopTarget where
  scheme : UrlScheme
  ip : Nat
  deriving DecidableEq, Repr

def isAllowedScheme : UrlScheme → Bool
  | .http => true
  | .https => true
  | _ => false

structure RedirectState where
  maxHops : Nat
  hopsUsed : Nat
  visited : List HopTarget
  deriving DecidableEq, Repr

inductive RedirectStep (isPublic : Nat → Bool) : RedirectState → RedirectState → Prop where
  | followRedirect (s : RedirectState) (t : HopTarget)
      (hCap : s.hopsUsed < s.maxHops)
      (hScheme : isAllowedScheme t.scheme = true)
      (hPub : isPublic t.ip = true) :
      RedirectStep isPublic s { s with hopsUsed := s.hopsUsed + 1, visited := t :: s.visited }

inductive RedirectReach (isPublic : Nat → Bool) : RedirectState → RedirectState → Prop where
  | refl (s : RedirectState) : RedirectReach isPublic s s
  | step {s1 s2 s3 : RedirectState} : RedirectStep isPublic s1 s2 → RedirectReach isPublic s2 s3 → RedirectReach isPublic s1 s3

def Statement : Prop :=
  ∀ (isPublic : Nat → Bool) (maxH : Nat) (s : RedirectState),
    RedirectReach isPublic { maxHops := maxH, hopsUsed := 0, visited := [] } s →
    s.hopsUsed ≤ maxH ∧
    (∀ t : HopTarget, t ∈ s.visited → (t.scheme = .http ∨ t.scheme = .https) ∧ isPublic t.ip = true)

end Autoprize