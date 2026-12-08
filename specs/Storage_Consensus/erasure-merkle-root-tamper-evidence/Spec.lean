namespace Autoprize

inductive MTree where
  | leaf (block : Nat)
  | branch (left right : MTree)

def merkleRoot (hLeaf : Nat → Nat) (hNode : Nat → Nat → Nat) : MTree → Nat
  | MTree.leaf b => hLeaf b
  | MTree.branch l r => hNode (merkleRoot hLeaf hNode l) (merkleRoot hLeaf hNode r)

def leavesOf : MTree → List Nat
  | MTree.leaf b => [b]
  | MTree.branch l r => leavesOf l ++ leavesOf r

def SameShape : MTree → MTree → Prop
  | MTree.leaf _, MTree.leaf _ => True
  | MTree.branch l1 r1, MTree.branch l2 r2 => SameShape l1 l2 ∧ SameShape r1 r2
  | _, _ => False

def Statement : Prop :=
  ∀ (hLeaf : Nat → Nat) (hNode : Nat → Nat → Nat) (t1 t2 : MTree),
    SameShape t1 t2 →
    merkleRoot hLeaf hNode t1 ≠ merkleRoot hLeaf hNode t2 →
    leavesOf t1 ≠ leavesOf t2

end Autoprize