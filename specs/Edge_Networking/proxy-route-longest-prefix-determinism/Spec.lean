namespace Autoprize

structure HttpRoute where
  pathSegs : List Nat
  backend : Nat
  deriving DecidableEq, Repr

def isListPrefix : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => (x == y) && isListPrefix xs ys

def betterRoute (best : Option HttpRoute) (cand : HttpRoute) : Option HttpRoute :=
  match best with
  | none => some cand
  | some b => if b.pathSegs.length < cand.pathSegs.length then some cand else some b

def selectRoute (req : List Nat) : List HttpRoute → Option HttpRoute
  | [] => none
  | r :: rs =>
    let rest := selectRoute req rs
    if isListPrefix r.pathSegs req then betterRoute rest r else rest

def Statement : Prop :=
  ∀ (routes : List HttpRoute) (req : List Nat),
    (∀ r : HttpRoute, selectRoute req routes = some r →
      r ∈ routes ∧ isListPrefix r.pathSegs req = true ∧
      ∀ r' : HttpRoute, r' ∈ routes → isListPrefix r'.pathSegs req = true →
        r'.pathSegs.length ≤ r.pathSegs.length) ∧
    ((∃ r' : HttpRoute, r' ∈ routes ∧ isListPrefix r'.pathSegs req = true) →
      ∃ r : HttpRoute, selectRoute req routes = some r)

end Autoprize