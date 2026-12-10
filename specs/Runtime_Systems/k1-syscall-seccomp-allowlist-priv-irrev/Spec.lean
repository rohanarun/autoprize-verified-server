namespace Autoprize

def PK1SyscallSeccompAllowlist2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallSeccompAllowlist2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallSeccompAllowlist2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallSeccompAllowlist2Run true evs = true

end Autoprize
