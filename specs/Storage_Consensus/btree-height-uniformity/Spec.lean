namespace Autoprize

inductive BTree where
  | leaf (keys : List Nat)
  | node (children : List BTree)

def HasDepth : Nat → BTree → Prop
  | 0, BTree.leaf _ => True
  | d + 1, BTree.node cs => cs ≠ [] ∧ ∀ c, c ∈ cs → HasDepth d c
  | _, _ => False

def Statement : Prop :=
  (∀ (d : Nat) (l r : BTree),
    HasDepth d l → HasDepth d r → HasDepth (d + 1) (BTree.node [l, r])) ∧
  (∀ (d : Nat) (c : BTree),
    HasDepth (d + 1) (BTree.node [c]) → HasDepth d c)

end Autoprize