namespace Autoprize

def PK2VmmFsFsSymlinkDepth7AllocBlk (used req quota : Nat) : Nat :=
  if used + req ≤ quota then used + req else used

def Statement : Prop :=
  ∀ u r q : Nat, u ≤ q → PK2VmmFsFsSymlinkDepth7AllocBlk u r q ≤ q ∧ u ≤ PK2VmmFsFsSymlinkDepth7AllocBlk u r q

end Autoprize
