namespace Autoprize

def PTcpTfoCookie9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PTcpTfoCookie9SafeShift sh ≤ 64 ∧ PTcpTfoCookie9SafeShift sh ≤ sh

end Autoprize
