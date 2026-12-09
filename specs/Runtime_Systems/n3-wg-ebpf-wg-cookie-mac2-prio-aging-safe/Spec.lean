namespace Autoprize

def PWgCookieMac25Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PWgCookieMac25Age prio maxPrio ∧ PWgCookieMac25Age prio maxPrio ≤ maxPrio

end Autoprize
