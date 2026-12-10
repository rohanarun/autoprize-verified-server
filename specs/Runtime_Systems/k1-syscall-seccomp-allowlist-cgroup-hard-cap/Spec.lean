namespace Autoprize

def PK1SyscallSeccompAllowlist3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 64 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 64 → PK1SyscallSeccompAllowlist3Charge used delta ≤ 64 ∧ used ≤ PK1SyscallSeccompAllowlist3Charge used delta

end Autoprize
