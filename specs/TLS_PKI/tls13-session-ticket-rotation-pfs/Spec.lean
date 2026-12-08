namespace Autoprize

structure KeyRing where
  curEpoch : Nat
  keys     : List Nat
  deriving DecidableEq

def rotateRing (win : Nat) (r : KeyRing) : KeyRing :=
  let next := r.curEpoch + 1
  { curEpoch := next
    keys := next :: r.keys.filter (fun e => next - win ≤ e ∧ e ≤ next) }

def canDecrypt (r : KeyRing) (ticketEpoch : Nat) : Prop :=
  ticketEpoch ∈ r.keys

inductive Reachable (win : Nat) : KeyRing -> Prop where
  | base : Reachable win { curEpoch := 0, keys := [0] }
  | rot {r : KeyRing} : Reachable win r -> Reachable win (rotateRing win r)

def Statement : Prop :=
  ∀ win r, Reachable win r ->
    (r.curEpoch ∈ r.keys) ∧
    (∀ e, canDecrypt r e -> e ≤ r.curEpoch ∧ r.curEpoch - win ≤ e)

end Autoprize
