namespace Autoprize

def PK1SyscallNoNewPrivs2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallNoNewPrivs2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallNoNewPrivs2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallNoNewPrivs2Run true evs = true

end Autoprize
