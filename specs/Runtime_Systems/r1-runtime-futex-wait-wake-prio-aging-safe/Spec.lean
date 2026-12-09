namespace Autoprize

def PFutexWaitWake5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PFutexWaitWake5Age prio maxPrio ∧ PFutexWaitWake5Age prio maxPrio ≤ maxPrio

end Autoprize
