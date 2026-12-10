namespace Autoprize

def PK1SyscallLandlockFsAcl2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallLandlockFsAcl2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallLandlockFsAcl2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallLandlockFsAcl2Run true evs = true

end Autoprize
