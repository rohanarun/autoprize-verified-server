namespace Autoprize

def PDtls13OldEpochDrain9SafeShift (sh : Nat) : Nat := min sh 128

def Statement : Prop :=
  ∀ sh : Nat, PDtls13OldEpochDrain9SafeShift sh ≤ 128 ∧ PDtls13OldEpochDrain9SafeShift sh ≤ sh

end Autoprize
