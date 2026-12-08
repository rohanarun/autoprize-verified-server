namespace Autoprize

structure Backend where
  id : Nat
  healthy : Bool
  deriving DecidableEq, Repr

def isHealthyBackend (cid : Nat) : List Backend → Bool
  | [] => false
  | b :: bs => if b.id == cid && b.healthy then true else isHealthyBackend cid bs

def firstHealthy : List Backend → Option Nat
  | [] => none
  | b :: bs => if b.healthy then some b.id else firstHealthy bs

def routeSticky (cookie : Option Nat) (pool : List Backend) : Option Nat :=
  match cookie with
  | some cid => if isHealthyBackend cid pool then some cid else firstHealthy pool
  | none => firstHealthy pool

def Statement : Prop :=
  (∀ (cid : Nat) (pool : List Backend),
    isHealthyBackend cid pool = true → routeSticky (some cid) pool = some cid) ∧
  (∀ (cookie : Option Nat) (pool : List Backend) (bid : Nat),
    routeSticky cookie pool = some bid → isHealthyBackend bid pool = true) ∧
  (∀ (cookie : Option Nat) (pool : List Backend),
    (∃ b : Backend, b ∈ pool ∧ b.healthy = true) → ∃ bid : Nat, routeSticky cookie pool = some bid)

end Autoprize