namespace Autoprize

def PK1SyscallOcloexecLeak9AfterExec (total cloexec : Nat) : Nat := total - cloexec

def Statement : Prop :=
  ∀ t c : Nat, c ≤ t → PK1SyscallOcloexecLeak9AfterExec t c + c = t ∧ PK1SyscallOcloexecLeak9AfterExec t c ≤ t

end Autoprize
