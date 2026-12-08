namespace Autoprize

structure RingNode where
  pos    : Nat
  nodeId : Nat
  deriving DecidableEq

def ringLookup (ring : List RingNode) (key : Nat) : Option RingNode :=
  match ring.find? (fun n => decide (key ≤ n.pos)) with
  | some n => some n
  | none   => ring.head?

def Statement : Prop :=
  (∀ ring key, ringLookup ring key = none ↔ ring = []) ∧
  (∀ ring key n, ringLookup ring key = some n -> n ∈ ring) ∧
  (∀ ring key, (∃ m ∈ ring, key ≤ m.pos) ->
    ∃ n, ringLookup ring key = some n ∧ n ∈ ring ∧ key ≤ n.pos)

end Autoprize
