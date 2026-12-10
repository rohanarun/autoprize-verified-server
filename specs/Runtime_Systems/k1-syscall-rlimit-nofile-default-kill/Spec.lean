namespace Autoprize

def PK1SyscallRlimitNofile0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallRlimitNofile0Permit a b = true → a = true ∧ b = false

end Autoprize
