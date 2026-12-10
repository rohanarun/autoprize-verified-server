namespace Autoprize

def PK1SyscallRlimitNofile9AfterExec (total cloexec : Nat) : Nat := total - cloexec

def Statement : Prop :=
  ∀ t c : Nat, c ≤ t → PK1SyscallRlimitNofile9AfterExec t c + c = t ∧ PK1SyscallRlimitNofile9AfterExec t c ≤ t

end Autoprize
