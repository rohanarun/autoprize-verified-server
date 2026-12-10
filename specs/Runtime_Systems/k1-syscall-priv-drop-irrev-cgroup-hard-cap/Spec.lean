namespace Autoprize

def PK1SyscallPrivDropIrrev3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 1000 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 1000 → PK1SyscallPrivDropIrrev3Charge used delta ≤ 1000 ∧ used ≤ PK1SyscallPrivDropIrrev3Charge used delta

end Autoprize
