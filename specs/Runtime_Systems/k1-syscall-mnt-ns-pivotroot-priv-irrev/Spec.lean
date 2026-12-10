namespace Autoprize

def PK1SyscallMntNsPivotroot2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallMntNsPivotroot2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallMntNsPivotroot2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallMntNsPivotroot2Run true evs = true

end Autoprize
