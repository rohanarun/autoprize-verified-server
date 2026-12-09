namespace Autoprize

def PWgTai64nMono5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PWgTai64nMono5Age prio maxPrio ∧ PWgTai64nMono5Age prio maxPrio ≤ maxPrio

end Autoprize
