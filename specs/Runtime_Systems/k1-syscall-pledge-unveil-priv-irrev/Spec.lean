namespace Autoprize

def PK1SyscallPledgeUnveil2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallPledgeUnveil2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallPledgeUnveil2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallPledgeUnveil2Run true evs = true

end Autoprize
