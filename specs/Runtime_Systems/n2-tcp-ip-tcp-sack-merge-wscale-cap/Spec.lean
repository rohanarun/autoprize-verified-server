namespace Autoprize

def PTcpSackMerge9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PTcpSackMerge9SafeShift sh ≤ 64 ∧ PTcpSackMerge9SafeShift sh ≤ sh

end Autoprize
