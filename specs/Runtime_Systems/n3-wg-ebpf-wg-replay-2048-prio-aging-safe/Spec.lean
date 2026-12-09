namespace Autoprize

def PWgReplay20485Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PWgReplay20485Age prio maxPrio ∧ PWgReplay20485Age prio maxPrio ≤ maxPrio

end Autoprize
