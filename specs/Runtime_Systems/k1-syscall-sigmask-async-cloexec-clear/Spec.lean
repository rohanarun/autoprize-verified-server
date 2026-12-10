namespace Autoprize

def PK1SyscallSigmaskAsync9AfterExec (total cloexec : Nat) : Nat := total - cloexec

def Statement : Prop :=
  ∀ t c : Nat, c ≤ t → PK1SyscallSigmaskAsync9AfterExec t c + c = t ∧ PK1SyscallSigmaskAsync9AfterExec t c ≤ t

end Autoprize
