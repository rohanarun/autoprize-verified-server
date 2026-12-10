namespace Autoprize

def PK1SyscallNoNewPrivs3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 16 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 16 → PK1SyscallNoNewPrivs3Charge used delta ≤ 16 ∧ used ≤ PK1SyscallNoNewPrivs3Charge used delta

end Autoprize
