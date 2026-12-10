namespace Autoprize

def PK1SyscallPrivDropIrrev2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallPrivDropIrrev2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallPrivDropIrrev2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallPrivDropIrrev2Run true evs = true

end Autoprize
