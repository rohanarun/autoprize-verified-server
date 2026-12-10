namespace Autoprize

def PK1SyscallEpollFdValid2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallEpollFdValid2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallEpollFdValid2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallEpollFdValid2Run true evs = true

end Autoprize
