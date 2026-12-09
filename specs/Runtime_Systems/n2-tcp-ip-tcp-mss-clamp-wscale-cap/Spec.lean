namespace Autoprize

def PTcpMssClamp9SafeShift (sh : Nat) : Nat := min sh 1460

def Statement : Prop :=
  ∀ sh : Nat, PTcpMssClamp9SafeShift sh ≤ 1460 ∧ PTcpMssClamp9SafeShift sh ≤ sh

end Autoprize
