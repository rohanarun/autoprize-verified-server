namespace Autoprize

def PDtls13OutOfOrder9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13OutOfOrder9SafeShift sh ≤ 64 ∧ PDtls13OutOfOrder9SafeShift sh ≤ sh

end Autoprize
