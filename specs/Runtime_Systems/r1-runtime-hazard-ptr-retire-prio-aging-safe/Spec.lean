namespace Autoprize

def PHazardPtrRetire5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PHazardPtrRetire5Age prio maxPrio ∧ PHazardPtrRetire5Age prio maxPrio ≤ maxPrio

end Autoprize
