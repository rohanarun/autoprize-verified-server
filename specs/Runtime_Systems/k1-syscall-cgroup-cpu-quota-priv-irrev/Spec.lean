namespace Autoprize

def PK1SyscallCgroupCpuQuota2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallCgroupCpuQuota2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallCgroupCpuQuota2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallCgroupCpuQuota2Run true evs = true

end Autoprize
