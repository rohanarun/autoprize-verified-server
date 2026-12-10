namespace Autoprize

def PK1SyscallRlimitNofile2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallRlimitNofile2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallRlimitNofile2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallRlimitNofile2Run true evs = true

end Autoprize
