namespace Autoprize

def PK1SyscallCgroupPidsMax0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallCgroupPidsMax0Permit a b = true → a = true ∧ b = false

end Autoprize
