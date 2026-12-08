namespace Autoprize

inductive TargetVer where
  | stable
  | canary
  deriving DecidableEq, Repr

def routeCanary (overrideHdr : Option Bool) (canaryPct bucket : Nat) : TargetVer :=
  match overrideHdr with
  | some true => .canary
  | some false => .stable
  | none => if bucket < canaryPct then .canary else .stable

def Statement : Prop :=
  (∀ pct b : Nat, routeCanary (some true) pct b = .canary) ∧
  (∀ pct b : Nat, routeCanary (some false) pct b = .stable) ∧
  (∀ b : Nat, routeCanary none 0 b = .stable) ∧
  (∀ b : Nat, b < 100 → routeCanary none 100 b = .canary)

end Autoprize