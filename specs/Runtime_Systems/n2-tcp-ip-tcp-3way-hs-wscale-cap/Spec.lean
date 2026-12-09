namespace Autoprize

def PTcp3wayHs9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PTcp3wayHs9SafeShift sh ≤ 64 ∧ PTcp3wayHs9SafeShift sh ≤ sh

end Autoprize
