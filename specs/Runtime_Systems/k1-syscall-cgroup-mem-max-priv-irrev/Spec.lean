namespace Autoprize

def PK1SyscallCgroupMemMax2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallCgroupMemMax2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallCgroupMemMax2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallCgroupMemMax2Run true evs = true

end Autoprize
