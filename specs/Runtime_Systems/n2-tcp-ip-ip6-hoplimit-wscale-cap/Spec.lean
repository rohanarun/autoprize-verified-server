namespace Autoprize

def PIp6Hoplimit9SafeShift (sh : Nat) : Nat := min sh 255

def Statement : Prop :=
  ∀ sh : Nat, PIp6Hoplimit9SafeShift sh ≤ 255 ∧ PIp6Hoplimit9SafeShift sh ≤ sh

end Autoprize
