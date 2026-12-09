namespace Autoprize

def PIcmpRateLimit9SafeShift (sh : Nat) : Nat := min sh 100

def Statement : Prop :=
  ∀ sh : Nat, PIcmpRateLimit9SafeShift sh ≤ 100 ∧ PIcmpRateLimit9SafeShift sh ≤ sh

end Autoprize
