namespace Autoprize

def followPtrs (nextPtr : Nat -> Option Nat) (pos : Nat) : List Nat :=
  match nextPtr pos with
  | none => [pos]
  | some target =>
      if h : target < pos then pos :: followPtrs nextPtr target
      else [pos]
termination_by pos

def Statement : Prop :=
  ∀ nextPtr pos,
    (followPtrs nextPtr pos).length ≤ pos + 1 ∧
    (∀ x ∈ followPtrs nextPtr pos, x ≤ pos) ∧
    (followPtrs nextPtr pos).Nodup

end Autoprize
