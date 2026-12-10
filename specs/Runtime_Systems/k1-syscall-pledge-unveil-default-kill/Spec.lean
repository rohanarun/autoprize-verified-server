namespace Autoprize

def PK1SyscallPledgeUnveil0Permit (allowed blocked : Bool) : Bool := allowed && !blocked

def Statement : Prop :=
  ∀ a b : Bool, PK1SyscallPledgeUnveil0Permit a b = true → a = true ∧ b = false

end Autoprize
