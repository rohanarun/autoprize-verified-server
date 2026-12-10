namespace Autoprize

def PK1SyscallSeccompAllowlist6CopyOk (off len userEnd : Nat) : Bool := decide (off + len ≤ userEnd)

def Statement : Prop :=
  ∀ o l e : Nat, PK1SyscallSeccompAllowlist6CopyOk o l e = true → o ≤ e ∧ o + l ≤ e

end Autoprize
