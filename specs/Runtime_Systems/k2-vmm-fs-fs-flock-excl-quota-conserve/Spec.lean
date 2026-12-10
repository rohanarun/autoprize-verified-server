namespace Autoprize

def PK2VmmFsFsFlockExcl7AllocBlk (used req quota : Nat) : Nat :=
  if used + req ≤ quota then used + req else used

def Statement : Prop :=
  ∀ u r q : Nat, u ≤ q → PK2VmmFsFsFlockExcl7AllocBlk u r q ≤ q ∧ u ≤ PK2VmmFsFsFlockExcl7AllocBlk u r q

end Autoprize
