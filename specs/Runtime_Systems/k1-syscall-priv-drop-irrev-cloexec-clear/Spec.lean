namespace Autoprize

def PK1SyscallPrivDropIrrev9AfterExec (total cloexec : Nat) : Nat := total - cloexec

def Statement : Prop :=
  ∀ t c : Nat, c ≤ t → PK1SyscallPrivDropIrrev9AfterExec t c + c = t ∧ PK1SyscallPrivDropIrrev9AfterExec t c ≤ t

end Autoprize
