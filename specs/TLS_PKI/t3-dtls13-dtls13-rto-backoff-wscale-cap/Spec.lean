namespace Autoprize

def PDtls13RtoBackoff9SafeShift (sh : Nat) : Nat := min sh 60

def Statement : Prop :=
  ∀ sh : Nat, PDtls13RtoBackoff9SafeShift sh ≤ 60 ∧ PDtls13RtoBackoff9SafeShift sh ≤ sh

end Autoprize
