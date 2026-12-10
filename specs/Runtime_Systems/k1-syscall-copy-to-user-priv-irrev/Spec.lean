namespace Autoprize

def PK1SyscallCopyToUser2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallCopyToUser2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallCopyToUser2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallCopyToUser2Run true evs = true

end Autoprize
