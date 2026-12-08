namespace Autoprize

inductive CacheDecision where
  | fresh | staleRevalidate | expired
  deriving DecidableEq

def decideCache (age maxAge swr : Nat) : CacheDecision :=
  if age ≤ maxAge then .fresh
  else if age ≤ maxAge + swr then .staleRevalidate
  else .expired

def Statement : Prop :=
  (∀ age maxAge swr, decideCache age maxAge swr = .fresh ↔ age ≤ maxAge) ∧
  (∀ age maxAge swr, decideCache age maxAge swr = .staleRevalidate ↔ (maxAge < age ∧ age ≤ maxAge + swr)) ∧
  (∀ age maxAge swr, decideCache age maxAge swr = .expired ↔ maxAge + swr < age)

end Autoprize
