namespace Autoprize

def PDtls13OldEpochDrain4Merge (l1 r1 l2 r2 : Nat) : Nat × Nat := (min l1 l2, max r1 r2)

def Statement : Prop :=
  ∀ l1 r1 l2 r2 x : Nat,
    ((l1 ≤ x ∧ x ≤ r1) ∨ (l2 ≤ x ∧ x ≤ r2)) →
    let m := PDtls13OldEpochDrain4Merge l1 r1 l2 r2
    m.1 ≤ x ∧ x ≤ m.2

end Autoprize
