namespace Autoprize

def PK1SyscallUserNsUidMap2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallUserNsUidMap2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallUserNsUidMap2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallUserNsUidMap2Run true evs = true

end Autoprize
