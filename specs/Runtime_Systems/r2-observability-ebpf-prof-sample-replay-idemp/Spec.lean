namespace Autoprize

def PEbpfProfSample3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PEbpfProfSample3ApplyRec (PEbpfProfSample3ApplyRec cur recLsn) recLsn = PEbpfProfSample3ApplyRec cur recLsn

end Autoprize
