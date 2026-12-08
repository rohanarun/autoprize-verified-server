namespace Autoprize

structure LeafPage where
  lo : Nat
  hi : Nat
  keys : List Nat

def LeafValid (p : LeafPage) : Prop :=
  p.lo ≤ p.hi ∧ ∀ k, k ∈ p.keys → p.lo ≤ k ∧ k ≤ p.hi

def LeafChainOrdered : List LeafPage → Prop
  | [] => True
  | [p] => LeafValid p
  | a :: b :: rest => LeafValid a ∧ a.hi < b.lo ∧ LeafChainOrdered (b :: rest)

def Statement : Prop :=
  ∀ (leaves : List LeafPage) (i j : Nat) (hi : i < leaves.length) (hj : j < leaves.length)
    (k1 k2 : Nat),
    LeafChainOrdered leaves →
    i < j →
    k1 ∈ (leaves[i]'hi).keys →
    k2 ∈ (leaves[j]'hj).keys →
    k1 < k2

end Autoprize