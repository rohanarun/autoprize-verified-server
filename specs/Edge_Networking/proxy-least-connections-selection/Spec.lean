namespace Autoprize

structure UpNode where
  id : Nat
  activeConns : Nat
  deriving DecidableEq, Repr

def pickLeastConn : List UpNode → Option UpNode
  | [] => none
  | u :: us =>
    match pickLeastConn us with
    | none => some u
    | some best => if u.activeConns ≤ best.activeConns then some u else some best

def Statement : Prop :=
  ∀ (pool : List UpNode),
    (∀ best : UpNode, pickLeastConn pool = some best →
      best ∈ pool ∧ ∀ b : UpNode, b ∈ pool → best.activeConns ≤ b.activeConns) ∧
    (pool ≠ [] → ∃ best : UpNode, pickLeastConn pool = some best)

end Autoprize