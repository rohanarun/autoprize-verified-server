namespace Autoprize

def PIp4IhlBounds9SafeShift (sh : Nat) : Nat := min sh 60

def Statement : Prop :=
  ∀ sh : Nat, PIp4IhlBounds9SafeShift sh ≤ 60 ∧ PIp4IhlBounds9SafeShift sh ≤ sh

end Autoprize
