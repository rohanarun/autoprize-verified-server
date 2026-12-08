namespace Autoprize

structure Backend where
  nodeId   : Nat
  healthy  : Bool
  draining : Bool
  deriving DecidableEq

def eligible (b : Backend) : Bool :=
  b.healthy && !b.draining

def pickBackend : List Backend -> Option Backend
  | [] => none
  | b :: rest => if eligible b then some b else pickBackend rest

def Statement : Prop :=
  ∀ (bs : List Backend),
    (∀ b, pickBackend bs = some b -> b ∈ bs ∧ b.healthy = true ∧ b.draining = false) ∧
    (pickBackend bs = none -> ∀ b, b ∈ bs -> b.healthy = false ∨ b.draining = true)

end Autoprize
