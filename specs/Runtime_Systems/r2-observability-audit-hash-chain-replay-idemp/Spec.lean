namespace Autoprize

def PAuditHashChain3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PAuditHashChain3ApplyRec (PAuditHashChain3ApplyRec cur recLsn) recLsn = PAuditHashChain3ApplyRec cur recLsn

end Autoprize
