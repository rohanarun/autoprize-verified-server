namespace Autoprize

inductive MinHeap where
  | empty
  | node (val : Nat) (left right : MinHeap)

def HeapMem (x : Nat) : MinHeap → Prop
  | MinHeap.empty => False
  | MinHeap.node v l r => x = v ∨ HeapMem x l ∨ HeapMem x r

def LeRoot (v : Nat) : MinHeap → Prop
  | MinHeap.empty => True
  | MinHeap.node rv _ _ => v ≤ rv

def IsMinHeap : MinHeap → Prop
  | MinHeap.empty => True
  | MinHeap.node v l r => LeRoot v l ∧ LeRoot v r ∧ IsMinHeap l ∧ IsMinHeap r

def Statement : Prop :=
  ∀ (v : Nat) (l r : MinHeap) (x : Nat),
    IsMinHeap (MinHeap.node v l r) →
    HeapMem x (MinHeap.node v l r) →
    v ≤ x

end Autoprize