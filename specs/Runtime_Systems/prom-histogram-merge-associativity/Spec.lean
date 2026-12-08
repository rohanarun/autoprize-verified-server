namespace Autoprize

def mergeCounts : List Nat -> List Nat -> List Nat
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x + y) :: mergeCounts xs ys

def nonDecr : List Nat -> Prop
  | [] => True
  | [_] => True
  | x :: y :: rest => x ≤ y ∧ nonDecr (y :: rest)

def Statement : Prop :=
  (∀ a b, mergeCounts a b = mergeCounts b a) ∧
  (∀ a b c, mergeCounts (mergeCounts a b) c = mergeCounts a (mergeCounts b c)) ∧
  (∀ a b, nonDecr a -> nonDecr b -> nonDecr (mergeCounts a b))

end Autoprize
