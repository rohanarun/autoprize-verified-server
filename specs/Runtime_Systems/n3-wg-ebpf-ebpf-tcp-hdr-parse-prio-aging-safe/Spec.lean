namespace Autoprize

def PEbpfTcpHdrParse5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PEbpfTcpHdrParse5Age prio maxPrio ∧ PEbpfTcpHdrParse5Age prio maxPrio ≤ maxPrio

end Autoprize
