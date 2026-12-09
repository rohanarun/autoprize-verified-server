namespace Autoprize

def PPromLabelCard3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PPromLabelCard3ApplyRec (PPromLabelCard3ApplyRec cur recLsn) recLsn = PPromLabelCard3ApplyRec cur recLsn

end Autoprize
