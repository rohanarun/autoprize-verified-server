namespace Autoprize

structure RingNode where
  nodeId : Nat
  rackId : Nat
  deriving DecidableEq

def selectDistinctRacks : Nat → List Nat → List RingNode → List RingNode
  | 0, _, _ => []
  | _, _, [] => []
  | r + 1, usedRacks, n :: rest =>
      if usedRacks.contains n.rackId then
        selectDistinctRacks (r + 1) usedRacks rest
      else
        n :: selectDistinctRacks r (n.rackId :: usedRacks) rest

def PairwiseDistinctRacks : List RingNode → Prop
  | [] => True
  | n :: rest => (∀ m, m ∈ rest → m.rackId ≠ n.rackId) ∧ PairwiseDistinctRacks rest

def Statement : Prop :=
  ∀ (r : Nat) (candidates : List RingNode),
    PairwiseDistinctRacks (selectDistinctRacks r [] candidates) ∧
    (selectDistinctRacks r [] candidates).length ≤ r

end Autoprize