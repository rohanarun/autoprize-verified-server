namespace Autoprize

inductive AppVer where
  | stable
  | canary
  deriving DecidableEq, Repr

def isVerActive (canaryActive : Bool) : AppVer → Bool
  | .stable => true
  | .canary => canaryActive

def routeSession (pinned : Option AppVer) (canaryActive : Bool) (canaryPct bucket : Nat) : AppVer :=
  match pinned with
  | some v => if isVerActive canaryActive v then v else .stable
  | none => if canaryActive && decide (bucket < canaryPct) then .canary else .stable

def Statement : Prop :=
  (∀ (v : AppVer) (canaryActive : Bool) (pct1 pct2 b1 b2 : Nat),
    isVerActive canaryActive v = true →
    routeSession (some v) canaryActive pct1 b1 = v ∧
    routeSession (some v) canaryActive pct1 b1 = routeSession (some v) canaryActive pct2 b2) ∧
  (∀ (pinned : Option AppVer) (pct b : Nat),
    routeSession pinned false pct b = .stable)

end Autoprize