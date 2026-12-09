namespace Autoprize

def PXdpL4DnatCsum5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PXdpL4DnatCsum5Age prio maxPrio ∧ PXdpL4DnatCsum5Age prio maxPrio ≤ maxPrio

end Autoprize
