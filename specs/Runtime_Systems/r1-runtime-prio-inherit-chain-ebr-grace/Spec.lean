namespace Autoprize

def PPrioInheritChain4CanFree (retireEpoch minReaderEpoch : Nat) : Bool :=
  decide (retireEpoch + 1 ≤ minReaderEpoch)

def Statement : Prop :=
  ∀ r m : Nat, PPrioInheritChain4CanFree r m = true → r < m

end Autoprize
