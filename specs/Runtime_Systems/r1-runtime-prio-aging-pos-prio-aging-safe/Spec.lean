namespace Autoprize

def PPrioAgingPos5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PPrioAgingPos5Age prio maxPrio ∧ PPrioAgingPos5Age prio maxPrio ≤ maxPrio

end Autoprize
