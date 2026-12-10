namespace Autoprize

def PK1SyscallPtraceYamaDeny9AfterExec (total cloexec : Nat) : Nat := total - cloexec

def Statement : Prop :=
  ∀ t c : Nat, c ≤ t → PK1SyscallPtraceYamaDeny9AfterExec t c + c = t ∧ PK1SyscallPtraceYamaDeny9AfterExec t c ≤ t

end Autoprize
