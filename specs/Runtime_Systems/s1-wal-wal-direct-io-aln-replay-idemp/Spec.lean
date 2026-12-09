namespace Autoprize

def PWalDirectIoAln3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalDirectIoAln3ApplyRec (PWalDirectIoAln3ApplyRec cur recLsn) recLsn = PWalDirectIoAln3ApplyRec cur recLsn

end Autoprize
