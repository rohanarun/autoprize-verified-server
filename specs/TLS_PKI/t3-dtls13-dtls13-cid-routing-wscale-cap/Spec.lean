namespace Autoprize

def PDtls13CidRouting9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13CidRouting9SafeShift sh ≤ 64 ∧ PDtls13CidRouting9SafeShift sh ≤ sh

end Autoprize
