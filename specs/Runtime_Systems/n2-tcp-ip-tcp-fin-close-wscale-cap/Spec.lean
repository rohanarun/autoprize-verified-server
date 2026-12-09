namespace Autoprize

def PTcpFinClose9SafeShift (sh : Nat) : Nat := min sh 120

def Statement : Prop :=
  ∀ sh : Nat, PTcpFinClose9SafeShift sh ≤ 120 ∧ PTcpFinClose9SafeShift sh ≤ sh

end Autoprize
