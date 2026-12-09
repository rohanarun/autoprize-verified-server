namespace Autoprize

def PPrioInheritChain3SlotStart (idx : Nat) : Nat := idx * 1

def Statement : Prop :=
  ∀ i j : Nat, i < j → PPrioInheritChain3SlotStart i + 1 ≤ PPrioInheritChain3SlotStart j

end Autoprize
