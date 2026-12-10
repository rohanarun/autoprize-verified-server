namespace Autoprize

def PK1SyscallMntNsPivotroot3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 256 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 256 → PK1SyscallMntNsPivotroot3Charge used delta ≤ 256 ∧ used ≤ PK1SyscallMntNsPivotroot3Charge used delta

end Autoprize
