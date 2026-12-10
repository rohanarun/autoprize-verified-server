namespace Autoprize

def PK1SyscallCapBoundingSet2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallCapBoundingSet2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallCapBoundingSet2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallCapBoundingSet2Run true evs = true

end Autoprize
