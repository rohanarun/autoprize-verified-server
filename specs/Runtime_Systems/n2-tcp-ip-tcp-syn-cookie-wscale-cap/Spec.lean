namespace Autoprize

def PTcpSynCookie9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PTcpSynCookie9SafeShift sh ≤ 64 ∧ PTcpSynCookie9SafeShift sh ≤ sh

end Autoprize
