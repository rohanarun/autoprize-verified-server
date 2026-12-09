namespace Autoprize

def PDtls13UnifiedHdr9SafeShift (sh : Nat) : Nat := min sh 128

def Statement : Prop :=
  ∀ sh : Nat, PDtls13UnifiedHdr9SafeShift sh ≤ 128 ∧ PDtls13UnifiedHdr9SafeShift sh ≤ sh

end Autoprize
