namespace Autoprize

def PK1SyscallPidNsIsolation2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallPidNsIsolation2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallPidNsIsolation2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallPidNsIsolation2Run true evs = true

end Autoprize
