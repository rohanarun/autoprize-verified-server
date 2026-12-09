namespace Autoprize

def PStructConcCancel5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PStructConcCancel5Age prio maxPrio ∧ PStructConcCancel5Age prio maxPrio ≤ maxPrio

end Autoprize
