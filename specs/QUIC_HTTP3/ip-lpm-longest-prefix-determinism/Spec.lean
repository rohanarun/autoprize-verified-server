namespace Autoprize

structure Route where
  maskLen : Nat
  netBits : Nat
  nextHop : Nat
  deriving DecidableEq, Repr

def routeMatch (ip : Nat) (r : Route) : Bool :=
  decide (ip / (2 ^ (32 - r.maskLen)) = r.netBits / (2 ^ (32 - r.maskLen)))

def pickBetter (best : Option Route) (cand : Route) : Option Route :=
  match best with
  | none => some cand
  | some b => if b.maskLen < cand.maskLen then some cand else some b

def lpmLookup (ip : Nat) : List Route → Option Route
  | [] => none
  | r :: rs =>
    let rest := lpmLookup ip rs
    if routeMatch ip r then pickBetter rest r else rest

def Statement : Prop :=
  ∀ (tbl : List Route) (ip : Nat),
    (∀ r : Route, lpmLookup ip tbl = some r →
      r ∈ tbl ∧ routeMatch ip r = true ∧
      ∀ r' : Route, r' ∈ tbl → routeMatch ip r' = true → r'.maskLen ≤ r.maskLen) ∧
    ((∃ r' : Route, r' ∈ tbl ∧ routeMatch ip r' = true) → ∃ r : Route, lpmLookup ip tbl = some r)

end Autoprize