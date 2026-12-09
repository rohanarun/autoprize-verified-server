namespace Autoprize

def PTcpWscaleShift9SafeShift (sh : Nat) : Nat := min sh 14

def Statement : Prop :=
  ∀ sh : Nat, PTcpWscaleShift9SafeShift sh ≤ 14 ∧ PTcpWscaleShift9SafeShift sh ≤ sh

end Autoprize
