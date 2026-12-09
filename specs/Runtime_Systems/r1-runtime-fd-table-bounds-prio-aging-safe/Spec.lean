namespace Autoprize

def PFdTableBounds5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PFdTableBounds5Age prio maxPrio ∧ PFdTableBounds5Age prio maxPrio ≤ maxPrio

end Autoprize
