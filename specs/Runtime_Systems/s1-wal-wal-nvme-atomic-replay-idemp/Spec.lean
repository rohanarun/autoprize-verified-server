namespace Autoprize

def PWalNvmeAtomic3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalNvmeAtomic3ApplyRec (PWalNvmeAtomic3ApplyRec cur recLsn) recLsn = PWalNvmeAtomic3ApplyRec cur recLsn

end Autoprize
