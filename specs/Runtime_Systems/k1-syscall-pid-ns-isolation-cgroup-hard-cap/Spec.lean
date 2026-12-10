namespace Autoprize

def PK1SyscallPidNsIsolation3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 1024 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 1024 → PK1SyscallPidNsIsolation3Charge used delta ≤ 1024 ∧ used ≤ PK1SyscallPidNsIsolation3Charge used delta

end Autoprize
