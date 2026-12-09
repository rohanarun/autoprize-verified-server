namespace Autoprize

def PTcpEcnCwr9SafeShift (sh : Nat) : Nat := min sh 32

def Statement : Prop :=
  ∀ sh : Nat, PTcpEcnCwr9SafeShift sh ≤ 32 ∧ PTcpEcnCwr9SafeShift sh ≤ sh

end Autoprize
