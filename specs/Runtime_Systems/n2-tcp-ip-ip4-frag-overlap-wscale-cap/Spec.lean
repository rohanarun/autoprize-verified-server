namespace Autoprize

def PIp4FragOverlap9SafeShift (sh : Nat) : Nat := min sh 1500

def Statement : Prop :=
  ∀ sh : Nat, PIp4FragOverlap9SafeShift sh ≤ 1500 ∧ PIp4FragOverlap9SafeShift sh ≤ sh

end Autoprize
