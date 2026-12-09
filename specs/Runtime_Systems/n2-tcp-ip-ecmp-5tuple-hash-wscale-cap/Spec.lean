namespace Autoprize

def PEcmp5tupleHash9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PEcmp5tupleHash9SafeShift sh ≤ 64 ∧ PEcmp5tupleHash9SafeShift sh ≤ sh

end Autoprize
