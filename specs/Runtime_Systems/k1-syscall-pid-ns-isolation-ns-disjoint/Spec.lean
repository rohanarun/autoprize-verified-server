namespace Autoprize

def PK1SyscallPidNsIsolation4CanAccess (nsA nsB : Nat) (ok : Bool) : Bool := decide (nsA = nsB) && ok

def Statement : Prop :=
  ∀ a b : Nat, ∀ ok : Bool, a ≠ b → PK1SyscallPidNsIsolation4CanAccess a b ok = false

end Autoprize
