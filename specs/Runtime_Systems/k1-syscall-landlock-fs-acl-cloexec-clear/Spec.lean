namespace Autoprize

def PK1SyscallLandlockFsAcl9AfterExec (total cloexec : Nat) : Nat := total - cloexec

def Statement : Prop :=
  ∀ t c : Nat, c ≤ t → PK1SyscallLandlockFsAcl9AfterExec t c + c = t ∧ PK1SyscallLandlockFsAcl9AfterExec t c ≤ t

end Autoprize
