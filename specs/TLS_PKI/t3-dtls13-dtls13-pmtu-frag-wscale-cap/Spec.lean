namespace Autoprize

def PDtls13PmtuFrag9SafeShift (sh : Nat) : Nat := min sh 1200

def Statement : Prop :=
  ∀ sh : Nat, PDtls13PmtuFrag9SafeShift sh ≤ 1200 ∧ PDtls13PmtuFrag9SafeShift sh ≤ sh

end Autoprize
