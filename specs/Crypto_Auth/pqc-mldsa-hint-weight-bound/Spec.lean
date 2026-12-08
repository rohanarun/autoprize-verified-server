namespace Autoprize

def polyWeight : List Bool → Nat
  | [] => 0
  | true :: xs => 1 + polyWeight xs
  | false :: xs => polyWeight xs

def totalHintWeight : List (List Bool) → Nat
  | [] => 0
  | p :: ps => polyWeight p + totalHintWeight ps

def Statement : Prop :=
  ∀ (omega : Nat) (polys : List (List Bool)),
    totalHintWeight polys ≤ omega →
    (∀ p ∈ polys, polyWeight p ≤ omega) ∧
    totalHintWeight polys + polys.length ≤ omega + polys.length

end Autoprize