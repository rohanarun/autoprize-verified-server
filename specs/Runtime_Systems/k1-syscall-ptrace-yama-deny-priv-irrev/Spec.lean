namespace Autoprize

def PK1SyscallPtraceYamaDeny2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallPtraceYamaDeny2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallPtraceYamaDeny2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallPtraceYamaDeny2Run true evs = true

end Autoprize
