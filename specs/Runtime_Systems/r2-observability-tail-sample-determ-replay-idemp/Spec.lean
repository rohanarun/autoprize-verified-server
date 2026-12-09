namespace Autoprize

def PTailSampleDeterm3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PTailSampleDeterm3ApplyRec (PTailSampleDeterm3ApplyRec cur recLsn) recLsn = PTailSampleDeterm3ApplyRec cur recLsn

end Autoprize
