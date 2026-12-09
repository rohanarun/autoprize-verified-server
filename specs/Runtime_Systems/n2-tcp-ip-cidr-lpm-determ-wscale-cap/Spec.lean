namespace Autoprize

def PCidrLpmDeterm9SafeShift (sh : Nat) : Nat := min sh 32

def Statement : Prop :=
  ∀ sh : Nat, PCidrLpmDeterm9SafeShift sh ≤ 32 ∧ PCidrLpmDeterm9SafeShift sh ≤ sh

end Autoprize
