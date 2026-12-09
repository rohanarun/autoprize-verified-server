namespace Autoprize

def PWgCookieMac15Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PWgCookieMac15Age prio maxPrio ∧ PWgCookieMac15Age prio maxPrio ≤ maxPrio

end Autoprize
