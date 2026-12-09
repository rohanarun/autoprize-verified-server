namespace Autoprize

def PTcpRstSeqInwin9SafeShift (sh : Nat) : Nat := min sh 65535

def Statement : Prop :=
  ∀ sh : Nat, PTcpRstSeqInwin9SafeShift sh ≤ 65535 ∧ PTcpRstSeqInwin9SafeShift sh ≤ sh

end Autoprize
