namespace Autoprize

def PChaseLevDeque5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PChaseLevDeque5Age prio maxPrio ∧ PChaseLevDeque5Age prio maxPrio ≤ maxPrio

end Autoprize
