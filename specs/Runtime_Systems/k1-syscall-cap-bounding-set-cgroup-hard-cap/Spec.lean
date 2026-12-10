namespace Autoprize

def PK1SyscallCapBoundingSet3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 41 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 41 → PK1SyscallCapBoundingSet3Charge used delta ≤ 41 ∧ used ≤ PK1SyscallCapBoundingSet3Charge used delta

end Autoprize
