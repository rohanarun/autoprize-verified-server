namespace Autoprize

def PK1SyscallUserNsUidMap0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallUserNsUidMap0Permit a b = true → a = true ∧ b = false

end Autoprize
