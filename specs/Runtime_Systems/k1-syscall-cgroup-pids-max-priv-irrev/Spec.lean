namespace Autoprize

def PK1SyscallCgroupPidsMax2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallCgroupPidsMax2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallCgroupPidsMax2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallCgroupPidsMax2Run true evs = true

end Autoprize
