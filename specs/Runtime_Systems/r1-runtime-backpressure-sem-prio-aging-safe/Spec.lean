namespace Autoprize

def PBackpressureSem5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PBackpressureSem5Age prio maxPrio ∧ PBackpressureSem5Age prio maxPrio ≤ maxPrio

end Autoprize
