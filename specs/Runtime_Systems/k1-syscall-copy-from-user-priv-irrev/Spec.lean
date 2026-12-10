namespace Autoprize

def PK1SyscallCopyFromUser2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallCopyFromUser2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallCopyFromUser2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallCopyFromUser2Run true evs = true

end Autoprize
