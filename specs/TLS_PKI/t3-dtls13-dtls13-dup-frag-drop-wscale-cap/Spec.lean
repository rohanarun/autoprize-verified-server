namespace Autoprize

def PDtls13DupFragDrop9SafeShift (sh : Nat) : Nat := min sh 64

def Statement : Prop :=
  ∀ sh : Nat, PDtls13DupFragDrop9SafeShift sh ≤ 64 ∧ PDtls13DupFragDrop9SafeShift sh ≤ sh

end Autoprize
