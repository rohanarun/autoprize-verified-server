namespace Autoprize

def PWalReplSlotPin3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalReplSlotPin3ApplyRec (PWalReplSlotPin3ApplyRec cur recLsn) recLsn = PWalReplSlotPin3ApplyRec cur recLsn

end Autoprize
