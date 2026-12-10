namespace Autoprize

def PK1SyscallPrivDropIrrev0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallPrivDropIrrev0Permit a b = true → a = true ∧ b = false

end Autoprize
