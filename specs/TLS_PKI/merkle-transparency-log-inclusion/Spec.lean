namespace Autoprize

inductive MerkleTree where
  | leaf   : Nat -> MerkleTree
  | branch : MerkleTree -> MerkleTree -> MerkleTree

inductive Dir where
  | L
  | R
  deriving DecidableEq

/-- Domain-separated Merkle hash function (RFC 9162 §2.1: distinct leaf vs interior node hashes). -/
structure HashFn where
  hLeaf : Nat -> Nat
  hNode : Nat -> Nat -> Nat

def merkleRoot (H : HashFn) : MerkleTree -> Nat
  | .leaf d => H.hLeaf d
  | .branch l r => H.hNode (merkleRoot H l) (merkleRoot H r)

/-- Follow a root-to-leaf path in the Merkle tree. -/
def getLeaf : MerkleTree -> List Dir -> Option Nat
  | .leaf d, [] => some d
  | .branch l _, .L :: rest => getLeaf l rest
  | .branch _ r, .R :: rest => getLeaf r rest
  | _, _ => none

/-- Verify a bottom-up Merkle inclusion proof (list of (directionFromRoot, siblingHash) from leaf up to root). -/
def evalProof (H : HashFn) (leafData : Nat) : List (Dir × Nat) -> Nat
  | [] => H.hLeaf leafData
  | (dir, sib) :: rest =>
      let sub := evalProof H leafData rest
      match dir with
      | .L => H.hNode sub sib
      | .R => H.hNode sib sub

/-- RFC 9162 Merkle Inclusion Soundness under collision resistance and domain separation. -/
def Statement : Prop :=
  ∀ (H : HashFn) (t : MerkleTree) (leafData : Nat) (proof : List (Dir × Nat)),
    (∀ a b, H.hLeaf a = H.hLeaf b -> a = b) ->
    (∀ a1 a2 b1 b2, H.hNode a1 a2 = H.hNode b1 b2 -> a1 = b1 ∧ a2 = b2) ->
    (∀ a b1 b2, H.hLeaf a ≠ H.hNode b1 b2) ->
    evalProof H leafData proof = merkleRoot H t ->
    getLeaf t (proof.map Prod.fst) = some leafData

end Autoprize
