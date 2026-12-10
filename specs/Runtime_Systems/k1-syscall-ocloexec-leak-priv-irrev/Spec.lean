namespace Autoprize

def PK1SyscallOcloexecLeak2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallOcloexecLeak2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallOcloexecLeak2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallOcloexecLeak2Run true evs = true

end Autoprize
