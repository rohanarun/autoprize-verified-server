namespace Autoprize

def PPrioInheritChain5Age (prio maxPrio : Nat) : Nat :=
  if prio < maxPrio then prio + 1 else maxPrio

def Statement : Prop :=
  ∀ prio maxPrio : Nat, 0 < maxPrio → prio ≤ maxPrio →
    prio ≤ PPrioInheritChain5Age prio maxPrio ∧ PPrioInheritChain5Age prio maxPrio ≤ maxPrio

end Autoprize
