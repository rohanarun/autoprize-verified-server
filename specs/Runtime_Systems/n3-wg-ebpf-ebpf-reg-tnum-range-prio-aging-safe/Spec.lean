namespace Autoprize

def PEbpfRegTnumRange5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PEbpfRegTnumRange5Age prio maxPrio ∧ PEbpfRegTnumRange5Age prio maxPrio ≤ maxPrio

end Autoprize
