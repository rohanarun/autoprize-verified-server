namespace Autoprize

def PK1SyscallCopyToUser3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 4096 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 4096 → PK1SyscallCopyToUser3Charge used delta ≤ 4096 ∧ used ≤ PK1SyscallCopyToUser3Charge used delta

end Autoprize
