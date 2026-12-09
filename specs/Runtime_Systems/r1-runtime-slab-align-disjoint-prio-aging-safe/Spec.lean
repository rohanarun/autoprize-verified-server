namespace Autoprize

def PSlabAlignDisjoint5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PSlabAlignDisjoint5Age prio maxPrio ∧ PSlabAlignDisjoint5Age prio maxPrio ≤ maxPrio

end Autoprize
