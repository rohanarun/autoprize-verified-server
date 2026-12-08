namespace Autoprize

structure Route where
  host      : Nat
  backendId : Nat
  adminOnly : Bool
  deriving DecidableEq

def lookupHost (routes : List Route) (host : Nat) (isInternal : Bool) : Option Nat :=
  match routes with
  | [] => none
  | r :: rest =>
      if r.host = host then
        if r.adminOnly && !isInternal then none else some r.backendId
      else lookupHost rest host isInternal

def Statement : Prop :=
  ∀ (routes : List Route) (host bid : Nat),
    (lookupHost routes host false = some bid ->
      ∃ r ∈ routes, r.host = host ∧ r.backendId = bid ∧ r.adminOnly = false) ∧
    ((∀ r ∈ routes, r.host ≠ host) -> ∀ isInt, lookupHost routes host isInt = none)

end Autoprize
