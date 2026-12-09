namespace Autoprize

def PDtls13NatRebinding9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13NatRebinding9SafeShift sh ≤ 64 ∧ PDtls13NatRebinding9SafeShift sh ≤ sh

end Autoprize
