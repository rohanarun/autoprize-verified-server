namespace Autoprize

def PIp6ExtHdrChain9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PIp6ExtHdrChain9SafeShift sh ≤ 64 ∧ PIp6ExtHdrChain9SafeShift sh ≤ sh

end Autoprize
