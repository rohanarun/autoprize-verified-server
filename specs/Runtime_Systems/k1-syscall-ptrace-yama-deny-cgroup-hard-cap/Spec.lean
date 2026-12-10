namespace Autoprize

def PK1SyscallPtraceYamaDeny3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 16 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 16 → PK1SyscallPtraceYamaDeny3Charge used delta ≤ 16 ∧ used ≤ PK1SyscallPtraceYamaDeny3Charge used delta

end Autoprize
