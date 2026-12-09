namespace Autoprize

def PTcpPawsTs9SafeShift (sh : Nat) : Nat := min sh 1024

def Statement : Prop :=
  ∀ sh : Nat, PTcpPawsTs9SafeShift sh ≤ 1024 ∧ PTcpPawsTs9SafeShift sh ≤ sh

end Autoprize
