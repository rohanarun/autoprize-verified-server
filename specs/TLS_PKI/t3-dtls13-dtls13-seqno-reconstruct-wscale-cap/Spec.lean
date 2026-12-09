namespace Autoprize

def PDtls13SeqnoReconstruct9SafeShift (sh : Nat) : Nat := min sh 256

def Statement : Prop :=
  ∀ sh : Nat, PDtls13SeqnoReconstruct9SafeShift sh ≤ 256 ∧ PDtls13SeqnoReconstruct9SafeShift sh ≤ sh

end Autoprize
