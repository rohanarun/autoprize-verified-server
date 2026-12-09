namespace Autoprize

def PWgRekeyAfterMsg5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PWgRekeyAfterMsg5Age prio maxPrio ∧ PWgRekeyAfterMsg5Age prio maxPrio ≤ maxPrio

end Autoprize
