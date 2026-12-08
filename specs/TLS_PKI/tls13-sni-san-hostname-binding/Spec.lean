namespace Autoprize

inductive SanEntry where
  | exact    (labels : List Nat)
  | wildcard (parent : List Nat)
  deriving DecidableEq

def sanMatches (entry : SanEntry) (host : List Nat) : Bool :=
  match entry with
  | .exact ls => ls == host
  | .wildcard parent =>
      match host with
      | _ :: rest => rest == parent && !parent.isEmpty
      | [] => false

def Statement : Prop :=
  (∀ ls, sanMatches (.exact ls) ls = true) ∧
  (∀ parent, sanMatches (.wildcard parent) parent = false) ∧
  (∀ parent a b, sanMatches (.wildcard parent) (a :: b :: parent) = false) ∧
  (∀ parent h, sanMatches (.wildcard parent) h = true ->
    h.length = parent.length + 1 ∧ parent ≠ [])

end Autoprize
