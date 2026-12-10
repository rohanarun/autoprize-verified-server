namespace Autoprize

def PK1SyscallNetNsVethIso2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallNetNsVethIso2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallNetNsVethIso2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallNetNsVethIso2Run true evs = true

end Autoprize
