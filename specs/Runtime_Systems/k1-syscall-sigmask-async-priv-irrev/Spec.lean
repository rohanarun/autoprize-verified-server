namespace Autoprize

def PK1SyscallSigmaskAsync2Step (dropped : Bool) (reqDrop : Bool) : Bool := dropped || reqDrop

def PK1SyscallSigmaskAsync2Run (d : Bool) (evs : List Bool) : Bool := evs.foldl PK1SyscallSigmaskAsync2Step d

def Statement : Prop :=
  ∀ evs : List Bool, PK1SyscallSigmaskAsync2Run true evs = true

end Autoprize
