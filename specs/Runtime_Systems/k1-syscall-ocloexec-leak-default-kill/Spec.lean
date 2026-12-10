namespace Autoprize

def PK1SyscallOcloexecLeak0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallOcloexecLeak0Permit a b = true → a = true ∧ b = false

end Autoprize
