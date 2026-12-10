namespace Autoprize

def PK1SyscallNoNewPrivs0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallNoNewPrivs0Permit a b = true → a = true ∧ b = false

end Autoprize
