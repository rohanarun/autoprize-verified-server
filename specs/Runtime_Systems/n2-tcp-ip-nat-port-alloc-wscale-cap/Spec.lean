namespace Autoprize

def PNatPortAlloc9SafeShift (sh : Nat) : Nat := min sh 16384

def Statement : Prop :=
  ∀ sh : Nat, PNatPortAlloc9SafeShift sh ≤ 16384 ∧ PNatPortAlloc9SafeShift sh ≤ sh

end Autoprize
