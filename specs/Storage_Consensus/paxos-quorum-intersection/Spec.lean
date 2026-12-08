namespace Autoprize

def subsetCount (n : Nat) (p : Nat → Bool) : Nat :=
  (List.range n).countP p

def Statement : Prop :=
  ∀ (n : Nat) (q1 q2 : Nat → Bool),
    subsetCount n q1 + subsetCount n q2 > n →
    ∃ i, i < n ∧ q1 i = true ∧ q2 i = true

end Autoprize